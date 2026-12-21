namespace education_slides_core;

import std;

inline fn is_divider(s: const u8[:], a: i64, b: i64) -> bool {
    let a1 = a + 1; let a2 = a + 2; return (b - a) == 3 && a >= 0 && a < s.len && a1 >= 0 && a1 < s.len && a2 >= 0 && a2 < s.len && s[a] == 45 && s[a1] == 45 && s[a2] == 45;
}
