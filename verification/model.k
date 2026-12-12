import std;
import fs_path from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 100 { var p: u8[>..] = []; p.push('/'); for j in i / 10 { p.append("x/"); } for j in i % 10 { p.append("../"); }
        let x = fs_path::normalize(p); let n = max(0, i / 10 - i % 10); law(i, n == 0, x == "/", x.len == max(1, 2 * n) && fs_path::normalize(x) == x); }
}
