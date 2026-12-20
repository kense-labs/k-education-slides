namespace education_slides_core;

import std;

fn is_divider(s: const u8[:], a: i64, b: i64) -> bool {
    return (b - a) == 3 && s[a] == 45 && s[a + 1] == 45 && s[a + 2] == 45;
}
