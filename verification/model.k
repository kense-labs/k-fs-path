import std;
import fs_path from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 100 {
        var p: u8[>..] = [];
        p.push('/');
        for j in i / 10 { p.append("x/"); }
        for j in i % 10 { p.append("../"); }
        let x = fs_path::normalize(p);
        let n = max(0, i / 10 - i % 10);
        law(i, n == 0, x == "/", x.len == max(1, 2 * n) && fs_path::normalize(x) == x);
    }
    let rel = fs_path::relative("/a/b/c", "/a/d/e.txt");
    law(100, true, rel == "../../d/e.txt", fs_path::is_absolute("/a/b") && !fs_path::is_absolute(rel));
    let bn = fs_path::basename("/a/b/file.tar.gz");
    let dn = fs_path::dirname("/a/b/file.tar.gz");
    let ext = fs_path::extension("/a/b/file.tar.gz");
    let st = fs_path::stem("/a/b/file.tar.gz");
    let we = fs_path::with_extension("/a/b/file.txt", "k");
    law(101, true, bn == "file.tar.gz" && dn == "/a/b", ext == "gz" && st == "file.tar" && we == "/a/b/file.k");
}
