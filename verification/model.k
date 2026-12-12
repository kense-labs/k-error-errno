import std;
import error_errno from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 80 { let result = error_errno::from_errno(i % 40, i >= 40); law(i, i == 11 || i == 75, result == "EAGAIN", result.len > 0 && error_errno::from_errno(-1, false) == "UNKNOWN"); }
}
