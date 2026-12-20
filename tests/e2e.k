import std;
import education_slides from "..";

fn main() {
    let deck = "Title\nBody\n---\nCode 1\nCode 2";
    let r = education_slides::make_slides(deck, 3);
    assert(r.ok && r.slide_count == 2 && r.max_slide_lines == 2);

    let over = education_slides::make_slides(deck, 1);
    assert(!over.ok && over.rc == 2);
    assert(education_slides::slides_diagnostic(over.rc) == "slide_exceeds_max_lines_budget");
    print("E2E OK");
}
