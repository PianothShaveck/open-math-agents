from pathlib import Path
p = Path("residue.cpp")
s = p.read_text()
s = s.replace("if (first_hit && local.hits) break;\n            const Candidate& a", "if (first_hit && local.hits) continue;\n            const Candidate& a")
s = s.replace("""    for (size_t j = 0; j < need.size(); ++j)
        if (a[j] + b[j] + c[j] + d[j] < need[j]) return false;
    return true;""", """#ifdef __AVX512BW__
    const __m512i ab = _mm512_add_epi16(_mm512_loadu_si512(a.data()), _mm512_loadu_si512(b.data()));
    const __m512i cd = _mm512_add_epi16(_mm512_loadu_si512(c.data()), _mm512_loadu_si512(d.data()));
    return !_mm512_cmplt_epu16_mask(_mm512_add_epi16(ab, cd), _mm512_loadu_si512(need.data()));
#else
    for (size_t j = 0; j < need.size(); ++j)
        if (a[j] + b[j] + c[j] + d[j] < need[j]) return false;
    return true;
#endif""")
s = s.replace("""    for (size_t j = 0; j < need.size(); ++j)
        result[j] = std::max(0, need[j] - a[j] - b[j]);""","""#ifdef __AVX512BW__
    const __m512i active = _mm512_add_epi16(_mm512_loadu_si512(a.data()), _mm512_loadu_si512(b.data()));
    _mm512_storeu_si512(result.data(), _mm512_subs_epu16(_mm512_loadu_si512(need.data()), active));
#else
    for (size_t j = 0; j < need.size(); ++j)
        result[j] = std::max(0, need[j] - a[j] - b[j]);
#endif""")
p.write_text(s)
