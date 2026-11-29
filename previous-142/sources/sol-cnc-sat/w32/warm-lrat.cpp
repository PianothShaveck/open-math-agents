// Reuse live RUP clauses from a timed-out cube in a more specific cube.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using Id = std::uint32_t;

static void require(bool predicate, const char *message) {
    if (!predicate) throw std::runtime_error(message);
}

struct Input {
    std::vector<unsigned char> bytes;
    Id pos = 0;

    explicit Input(const char *path) {
        std::ifstream file(path, std::ios::binary | std::ios::ate);
        const auto end = file.tellg();
        require(end > 0 && end < std::numeric_limits<Id>::max(), "invalid LRAT size");
        bytes.resize(end);
        file.seekg(0);
        require(bool(file.read(reinterpret_cast<char *>(bytes.data()), bytes.size())),
                "could not read LRAT");
    }

    Id symbol() {
        Id value = 0;
        for (unsigned shift = 0; shift <= 28; shift += 7) {
            const unsigned byte = bytes.at(pos++);
            value |= (byte & 127) << shift;
            if (byte < 128) return value;
        }
        throw std::runtime_error("invalid binary LRAT symbol");
    }
};

static void keep_complete_records(Input &trace) {
    Id end = 0;
    try {
        while (trace.pos < trace.bytes.size()) {
            char opcode = trace.bytes[trace.pos++];
            if (opcode == 'a') {
                trace.symbol();
                while (trace.symbol()) {}
            } else {
                require(opcode == 'd', "unexpected LRAT opcode");
            }
            while (trace.symbol()) {}
            end = trace.pos;
        }
    } catch (const std::out_of_range &) {
        // An interrupted write can end in the middle of its last action.
    }
    require(end > 0, "no complete LRAT records");
    trace.bytes.resize(end);
    trace.pos = 0;
}

static void emit(std::ostream &out, Id value) {
    while (value >= 128) {
        out.put(char((value & 127) | 128));
        value >>= 7;
    }
    out.put(char(value));
}

struct Dimacs {
    Id vars;
    Id count;
    std::ifstream in;

    explicit Dimacs(const char *path) : in(path) {
        std::string p, cnf, rest;
        in >> p >> cnf >> vars >> count;
        require(bool(in) && p == "p" && cnf == "cnf", "invalid DIMACS header");
        std::getline(in, rest);
    }
};

struct Node {
    Id offset = 0;
    Id mapped = 0;
    unsigned width = 0;
    bool valid = false;
    bool active = false;
    bool selected = false;
    bool used = false;
};

static void prepare(const char *parent_path, const char *child_path, const char *trace_path,
                    const char *cnf_path, const char *prefix_path, const char *map_path,
                    Id max_clauses) {
    Dimacs parent(parent_path), child(child_path);
    require(parent.vars == child.vars && parent.count <= child.count, "incompatible cube CNFs");
    std::vector<std::string> base;
    std::string row, original;
    for (Id i = 0; i < child.count; ++i) {
        require(bool(std::getline(child.in, row)), "incomplete child formula");
        if (i < parent.count) {
            require(bool(std::getline(parent.in, original)) && row == original,
                    "child does not begin with the parent clauses");
        }
        base.push_back(row);
    }
    require(!std::getline(child.in, row) && !std::getline(parent.in, original), "extra clauses");
    Input trace(trace_path);
    keep_complete_records(trace);
    std::vector<Node> nodes(parent.count + 1);
    for (Id id = 1; id <= parent.count; ++id) {
        nodes[id].mapped = id;
        nodes[id].valid = nodes[id].active = true;
    }

    Id rat = 0;
    while (trace.pos < trace.bytes.size()) {
        char opcode = trace.bytes[trace.pos++];
        if (opcode == 'd') {
            for (Id symbol; (symbol = trace.symbol());) nodes.at(symbol >> 1).active = false;
            continue;
        }
        require(opcode == 'a', "unexpected LRAT opcode");
        Id id = trace.symbol() >> 1;
        require(id >= nodes.size(), "non-increasing LRAT addition");
        nodes.resize(id + 1);
        Node &node = nodes[id];
        node.offset = trace.pos;
        while (trace.symbol()) ++node.width;
        require(node.width > 0, "parent already contains an empty clause");
        node.valid = node.active = true;
        for (Id symbol; (symbol = trace.symbol());) {
            const auto &hint = nodes.at(symbol >> 1);
            if (symbol & 1) ++rat;
            if ((symbol & 1) || !hint.valid || !hint.active || (symbol >> 1) >= id)
                node.valid = false;
        }
    }

    Id selected = 0;
    for (unsigned width = 1; width <= 8; ++width) {
        for (Id id = nodes.size() - 1; id > parent.count && selected < max_clauses; --id) {
            auto &node = nodes[id];
            if (node.valid && node.active && node.width == width) {
                node.selected = node.used = true;
                ++selected;
            }
        }
    }
    require(selected > 0, "no live RUP clauses");
    for (Id id = nodes.size() - 1; id > parent.count; --id) {
        if (!nodes[id].used) continue;
        trace.pos = nodes[id].offset;
        while (trace.symbol()) {}
        for (Id symbol; (symbol = trace.symbol());) nodes.at(symbol >> 1).used = true;
    }

    std::ofstream cnf(cnf_path), prefix(prefix_path, std::ios::binary), map(map_path);
    require(bool(cnf) && bool(prefix) && bool(map), "could not open warm-start outputs");
    cnf << "p cnf " << child.vars << ' ' << child.count + selected << '\n';
    for (const auto &clause : base) cnf << clause << '\n';
    Id mapped = child.count;
    map << child.count << ' ' << child.count + selected << '\n';
    trace.pos = 0;
    while (trace.pos < trace.bytes.size()) {
        char opcode = trace.bytes[trace.pos++];
        if (opcode == 'd') {
            bool wrote = false;
            for (Id symbol; (symbol = trace.symbol());) {
                Id id = symbol >> 1;
                if (id <= parent.count || !nodes[id].mapped) continue;
                if (!wrote) prefix.put('d');
                emit(prefix, 2 * nodes[id].mapped);
                wrote = true;
            }
            if (wrote) prefix.put(0);
            continue;
        }
        Id id = trace.symbol() >> 1;
        auto &node = nodes[id];
        if (node.used) {
            node.mapped = ++mapped;
            prefix.put('a');
            emit(prefix, 2 * mapped);
        }
        for (Id symbol; (symbol = trace.symbol());) {
            if (node.used) emit(prefix, symbol);
            if (node.selected)
                cnf << ((symbol & 1) ? -std::int64_t(symbol >> 1) : std::int64_t(symbol >> 1)) << ' ';
        }
        if (node.used) prefix.put(0);
        if (node.selected) {
            cnf << "0\n";
            map << mapped << '\n';
        }
        for (Id symbol; (symbol = trace.symbol());) {
            if (node.used) {
                require(!(symbol & 1) && nodes[symbol >> 1].mapped, "unmapped RUP hint");
                emit(prefix, 2 * nodes[symbol >> 1].mapped);
            }
        }
        if (node.used) prefix.put(0);
    }
    bool wrote = false;
    for (Id id = parent.count + 1; id < nodes.size(); ++id) {
        const auto &node = nodes[id];
        if (node.active && node.mapped && !node.selected) {
            if (!wrote) prefix.put('d');
            emit(prefix, 2 * node.mapped);
            wrote = true;
        }
    }
    if (wrote) prefix.put(0);
    map << mapped << '\n';
    std::cout << selected << " live RUP clauses, " << mapped - child.count
              << " prefix additions, " << rat << " negative hints skipped\n";
}

static void compose(const char *prefix_path, const char *map_path, const char *suffix_path,
                    const char *result_path) {
    std::ifstream map(map_path), prefix(prefix_path, std::ios::binary);
    std::ofstream result(result_path, std::ios::binary);
    Id base, warm, end;
    require(bool(prefix) && bool(result) && bool(map >> base >> warm) && base < warm, "bad map");
    std::vector<Id> indices(warm - base);
    for (auto &id : indices) require(bool(map >> id), "incomplete map");
    require(bool(map >> end), "missing end of prefix");
    auto remap = [&](Id symbol) {
        Id id = symbol >> 1;
        if (id > warm) id = end + id - warm;
        else if (id > base) id = indices[id - base - 1];
        return 2 * id + (symbol & 1);
    };
    result << prefix.rdbuf();
    Input suffix(suffix_path);
    keep_complete_records(suffix);
    while (suffix.pos < suffix.bytes.size()) {
        char opcode = suffix.bytes[suffix.pos++];
        result.put(opcode);
        if (opcode == 'a') {
            emit(result, remap(suffix.symbol()));
            for (Id symbol; (symbol = suffix.symbol());) emit(result, symbol);
            result.put(0);
        } else {
            require(opcode == 'd', "unexpected LRAT opcode");
        }
        for (Id symbol; (symbol = suffix.symbol());) emit(result, remap(symbol));
        result.put(0);
    }
    require(bool(result), "could not write combined proof");
}

int main(int argc, char **argv) {
    try {
        std::string mode = argc > 1 ? argv[1] : "";
        if (mode == "prepare" && argc == 9) {
            prepare(argv[2], argv[3], argv[4], argv[5], argv[6], argv[7], std::stoul(argv[8]));
        } else if (mode == "compose" && argc == 6) {
            compose(argv[2], argv[3], argv[4], argv[5]);
        } else {
            throw std::runtime_error("expected prepare or compose");
        }
    } catch (const std::exception &err) {
        std::cerr << err.what() << '\n';
        return 1;
    }
}
