#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

using U32 = std::uint32_t;

class InvalidTrace : public std::runtime_error {
public:
    using std::runtime_error::runtime_error;
};

class Trace {
public:
    explicit Trace(const char *path) {
        std::ifstream input(path, std::ios::binary | std::ios::ate);
        if (!input || input.tellg() < 1 ||
            input.tellg() > std::numeric_limits<U32>::max()) {
            throw std::runtime_error("invalid trace size");
        }
        bytes.resize(input.tellg());
        input.seekg(0);
        if (!input.read(reinterpret_cast<char *>(bytes.data()), bytes.size())) {
            throw std::runtime_error("failed to read trace");
        }
    }

    U32 symbol() {
        U32 code = 0;
        for (int shift = 0; shift < 35; shift += 7) {
            unsigned byte = bytes.at(pos++);
            code |= (byte & 127) << shift;
            if (byte < 128) return code;
        }
        throw InvalidTrace("invalid variable-length integer");
    }

    U32 index_additions(U32 initial) {
        offsets.resize(initial+1);
        while (pos < bytes.size()) {
            U32 entry = pos;
            switch (bytes.at(pos++)) {
            case 'd':
                while (symbol()) {}
                break;
            case 'a': {
                U32 id = symbol() >> 1;
                if (id < offsets.size()) throw InvalidTrace("non-increasing id");
                offsets.resize(id+1);
                offsets[id] = entry+1;
                U32 first = symbol();
                if (first == 0) return id;
                while (symbol()) {}
                while (symbol()) {}
                break;
            }
            default:
                throw InvalidTrace("invalid LRAT opcode");
            }
        }
        throw InvalidTrace("trace has no empty-clause addition");
    }

    void trim(U32 initial, U32 contradiction, std::ostream &out) {
        std::vector<U32> new_ids(offsets.size());
        new_ids[contradiction] = 1;
        for (U32 id = contradiction; id > initial; --id) {
            if (!new_ids[id]) continue;
            if (!offsets[id] && id != contradiction) {
                throw InvalidTrace("unknown clause reference");
            }
            pos = offsets[id];
            symbol();
            while (symbol()) {}
            for (U32 hint; (hint = symbol());) {
                U32 dep = hint >> 1;
                if (dep >= id || dep == 0) throw InvalidTrace("bad dependency");
                new_ids[dep] = 1;
            }
        }
        for (U32 id = 1; id <= initial; ++id) new_ids[id] = id;
        U32 total = initial;
        for (U32 id = initial+1; id <= contradiction; ++id) {
            if (new_ids[id]) new_ids[id] = ++total;
        }
        pos = 0;
        for (;;) {
            char op = bytes.at(pos++);
            if (op == 'd') {
                bool wrote = false;
                for (U32 del; (del = symbol());) {
                    U32 id = new_ids.at(del >> 1);
                    if (id) {
                        if (!wrote) out.put('d');
                        emit(out, 2*id);
                        wrote = true;
                    }
                }
                if (wrote) out.put(0);
                continue;
            }
            U32 old_id = symbol() >> 1;
            U32 new_id = new_ids[old_id];
            if (new_id) {
                out.put('a');
                emit(out, 2*new_id);
            }
            U32 start = pos;
            while (symbol()) {}
            if (new_id) out.write(reinterpret_cast<char *>(bytes.data()+start), pos-start);
            for (U32 hint; (hint = symbol());) {
                if (new_id) emit(out, 2*new_ids.at(hint >> 1) + (hint & 1));
            }
            if (new_id) out.put(0);
            if (old_id == contradiction) break;
        }
        std::cout << total-initial << " additions retained through contradiction " << contradiction << '\n';
    }

private:
    std::vector<unsigned char> bytes;
    std::vector<U32> offsets;
    U32 pos = 0;

    static void emit(std::ostream &out, U32 code) {
        while (code >= 128) {
            out.put((code & 127) | 128);
            code >>= 7;
        }
        out.put(code);
    }
};

int main(int argc, char **argv) {
    try {
        if (argc != 4) throw std::runtime_error("usage: trim original-clause-count in.lrat out.lrat");
        U32 initial = std::stoul(argv[1]);
        Trace trace(argv[2]);
        U32 empty = trace.index_additions(initial);
        // Batch writes when the proof directory is on a mounted Windows drive.
        std::vector<char> buffer(1 << 20);
        std::ofstream output;
        output.rdbuf()->pubsetbuf(buffer.data(), buffer.size());
        output.open(argv[3], std::ios::binary);
        if (!output) throw std::runtime_error("failed to open trimmed trace");
        trace.trim(initial, empty, output);
        output.close();
        if (!output) throw std::runtime_error("failed to write trimmed trace");
    } catch (const InvalidTrace &error) {
        std::cerr << error.what() << '\n';
        return 2;
    } catch (const std::out_of_range &error) {
        std::cerr << "truncated or out-of-range trace: " << error.what() << '\n';
        return 2;
    } catch (const std::exception &error) {
        std::cerr << error.what() << '\n';
        return 1;
    }
}
