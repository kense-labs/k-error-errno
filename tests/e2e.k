import std;
import error_errno from "..";

fn main() {
    assert(error_errno::describe(2, true) == "ENOENT (2)" && error_errno::describe(500, false) == "UNKNOWN (500)");
    print("E2E OK");
}
