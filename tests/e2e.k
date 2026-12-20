import std;
import source_cst from "..";

fn main() {
    let r = source_cst::replace_range("/*c*/ let x = 1;", 10, 11, "val");
    assert(r.ok && r.delta == 2 && r.text[..] == "/*c*/ let val = 1;");

    let bad = source_cst::replace_range("abc", 2, 1, "x");
    assert(!bad.ok && bad.rc == 1);
    assert(source_cst::cst_diagnostic(bad.rc) == "invalid_byte_range");
    print("E2E OK");
}
