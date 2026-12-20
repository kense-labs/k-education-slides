import std;
import education_slides from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let decks: const u8[:][4] = ["", "a", "a\nb\n---\nc", "a\nb\nc"];
    let lims:  const i64[4]   = [0, 1, 2, 3];
    let maxls: const i64[4]   = [0, 1, 2, 3];
    var idx: i64 = 0;
    for di in 0..4 {
        for li in 0..4 {
            let exp = di > 0 && lims[li] > 0 && maxls[di] <= lims[li];
            let r = education_slides::make_slides(decks[di], lims[li]);
            let post = if exp { r.rc == 0 && r.max_slide_lines == maxls[di] } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
