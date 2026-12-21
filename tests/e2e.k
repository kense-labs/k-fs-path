import std;
import fs_path from "..";

fn main() {
    assert(fs_path::normalize("/a/./b/../c") == "/a/c");
    assert(fs_path::combine("a", "../b") == "b");
    assert(fs_path::relative("/a/b", "/a/c") == "../c");
    assert(fs_path::relative("/a/b", "/a/b") == ".");
    assert(fs_path::relative("/a/b", "/a/b/c/d") == "c/d");
    assert(fs_path::normalize("../../x") == "../../x");
    assert(fs_path::is_absolute("/a/b"));
    assert(!fs_path::is_absolute("a/b"));
    assert(!fs_path::is_absolute(""));
    assert(fs_path::basename("/a/b/c.txt") == "c.txt");
    assert(fs_path::basename("/a/b/") == "b");
    assert(fs_path::basename("/") == "/");
    assert(fs_path::basename("") == "");
    assert(fs_path::dirname("/a/b/c.txt") == "/a/b");
    assert(fs_path::dirname("/a") == "/");
    assert(fs_path::dirname("/") == "/");
    assert(fs_path::dirname("a") == ".");
    assert(fs_path::extension("/a/b/file.tar.gz") == "gz");
    assert(fs_path::extension(".bashrc") == "");
    assert(fs_path::extension("dir.d/file") == "");
    assert(fs_path::stem("/a/b/file.tar.gz") == "file.tar");
    assert(fs_path::stem(".bashrc") == ".bashrc");
    assert(fs_path::with_extension("/a/b/file.txt", "md") == "/a/b/file.md");
    assert(fs_path::with_extension("/a/b/file.txt", "") == "/a/b/file");
    assert(fs_path::with_extension("/a/b/file", "k") == "/a/b/file.k");
    print("E2E OK");
}
