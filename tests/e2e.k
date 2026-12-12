import std;
import fs_path from "..";

fn main() {
    assert(fs_path::normalize("/a/./b/../c") == "/a/c"); assert(fs_path::combine("a", "../b") == "b"); assert(fs_path::relative("/a/b", "/a/c") == "../c"); assert(fs_path::normalize("../../x") == "../../x");
    print("E2E OK");
}
