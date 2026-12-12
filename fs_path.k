namespace fs_path;

import std;

fn normalize(path: const u8[:]) -> u8[>..] {
    let absolute = starts_with(path, "/");
    var parts: const u8[:][>..<] = [];
    for x in split(path, '/') {
        if x.len == 0 || x == "." { continue; }
        if x == ".." {
            if parts.len > 0 && parts[parts.len - 1] != ".." { parts.resize(parts.len - 1); continue; }
            if absolute { continue; }
        }
        parts.push(x);
    }
    var out: u8[>..] = [];
    if absolute { out.push('/'); }
    for i in parts.len { if i > 0 { out.push('/'); } out.append(parts[i]); }
    if out.len == 0 { out.push('.'); }
    return out;
}
fn combine(base: const u8[:], part: const u8[:]) -> u8[>..] {
    if starts_with(part, "/") || base.len == 0 { return normalize(part); }
    return normalize(str(base, "/", part));
}
fn relative(base: const u8[:], path: const u8[:]) -> u8[>..] {
    let a = normalize(base); let b = normalize(path);
    if starts_with(a, "/") != starts_with(b, "/") { return normalize(path); }
    let left = split(a, '/'); let right = split(b, '/'); var n = 0;
    while n < min(left.len, right.len) && left[n] == right[n] { n += 1; }
    var out: u8[>..] = [];
    for i in n..left.len { if left[i].len > 0 && left[i] != "." { out.append("../"); } }
    for i in n..right.len { out.append(right[i]); out.push('/'); }
    return normalize(out);
}
