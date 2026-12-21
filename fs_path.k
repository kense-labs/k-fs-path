namespace fs_path;

import std;

inline fn normalize(path: const u8[:]) -> u8[>..] {
    let pn = path.len;
    let absolute = pn > 0 && path[0] == '/';
    var parts: const u8[:][>..<] = [];
    var pos = 0;
    while pos < pn {
        while pos < pn && path[pos] == '/' { pos += 1; }
        if pos >= pn { break; }
        var end = pos;
        while end < pn && path[end] != '/' { end += 1; }
        let x = path[pos..end];
        pos = end;
        if x.len == 1 && x[0] == '.' { continue; }
        if x.len == 2 && x[0] == '.' && x[1] == '.' {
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
inline fn combine(base: const u8[:], part: const u8[:]) -> u8[>..] {
    if starts_with(part, "/") || base.len == 0 { return normalize(part); }
    return normalize(str(base, "/", part));
}
inline fn relative(base: const u8[:], path: const u8[:]) -> u8[>..] {
    let a = normalize(base); let b = normalize(path);
    if starts_with(a, "/") != starts_with(b, "/") { return normalize(path); }
    let left = split(a, '/'); let right = split(b, '/'); var n = 0;
    let lim = if left.len < right.len { left.len } else { right.len };
    while n < lim && left[n] == right[n] { n += 1; }
    var out: u8[>..] = [];
    for i in n..left.len { if left[i].len > 0 && left[i] != "." { out.append("../"); } }
    for i in n..right.len { out.append(right[i]); out.push('/'); }
    return normalize(out);
}
