namespace fs_path;

import std;

inline fn is_absolute(path: const u8[:]) -> bool {
    return path.len > 0 && path[0] == '/';
}

inline fn normalize(path: const u8[:]) -> u8[>..] {
    let pn = path.len;
    let absolute = pn > 0 && path[0] == '/';
    var out: u8[>..] = [];
    if absolute { out.push('/'); }
    var dotdot_end = 0;
    var pos = 0;
    while pos < pn {
        while pos < pn && path[pos] == '/' { pos += 1; }
        if pos >= pn { break; }
        var end = pos;
        while end < pn && path[end] != '/' { end += 1; }
        let seg_len = end - pos;
        if seg_len == 1 && path[pos] == '.' {
            pos = end;
            continue;
        }
        if seg_len == 2 && path[pos] == '.' && path[pos + 1] == '.' {
            pos = end;
            if absolute {
                if out.len > 1 {
                    var k = out.len - 1;
                    while k > 0 && out[k] != '/' { k -= 1; }
                    out.resize(if k == 0 { 1 } else { k });
                }
                continue;
            }
            if out.len > dotdot_end {
                var k = out.len;
                while k > dotdot_end && out[k - 1] != '/' { k -= 1; }
                if k > 0 && out[k - 1] == '/' { k -= 1; }
                out.resize(k);
                continue;
            }
            if out.len > 0 { out.push('/'); }
            out.push('.');
            out.push('.');
            dotdot_end = out.len;
            continue;
        }
        if out.len > 1 || (!absolute && out.len > 0) { out.push('/'); }
        out.append(path[pos..end]);
        pos = end;
    }
    if out.len == 0 { out.push('.'); }
    return out;
}

inline fn combine(base: const u8[:], part: const u8[:]) -> u8[>..] {
    if is_absolute(part) || base.len == 0 { return normalize(part); }
    var buf: u8[>..] = [];
    buf.append(base);
    buf.push('/');
    buf.append(part);
    return normalize(buf);
}

inline fn relative(base: const u8[:], path: const u8[:]) -> u8[>..] {
    let a = normalize(base);
    let b = normalize(path);
    if is_absolute(a) != is_absolute(b) { return b; }
    let an = a.len;
    let bn = b.len;
    var ai = if is_absolute(a) { 1 } else { 0 };
    var bi = if is_absolute(b) { 1 } else { 0 };
    if an == 1 && a[0] == '.' { ai = 1; }
    if bn == 1 && b[0] == '.' { bi = 1; }
    while ai < an && bi < bn {
        var ae = ai;
        while ae < an && a[ae] != '/' { ae += 1; }
        var be = bi;
        while be < bn && b[be] != '/' { be += 1; }
        if ae - ai != be - bi || a[ai..ae] != b[bi..be] { break; }
        ai = if ae < an { ae + 1 } else { an };
        bi = if be < bn { be + 1 } else { bn };
    }
    var out: u8[>..] = [];
    while ai < an {
        var ae = ai;
        while ae < an && a[ae] != '/' { ae += 1; }
        if ae > ai {
            if out.len > 0 { out.push('/'); }
            out.push('.');
            out.push('.');
        }
        ai = if ae < an { ae + 1 } else { an };
    }
    if bi < bn {
        if out.len > 0 { out.push('/'); }
        out.append(b[bi..bn]);
    }
    if out.len == 0 { out.push('.'); }
    return out;
}

inline fn basename(path: const u8[:]) -> const u8[:] {
    var end = path.len;
    while end > 0 && path[end - 1] == '/' { end -= 1; }
    if end == 0 { return if path.len > 0 { "/" } else { "" }; }
    var start = end;
    while start > 0 && path[start - 1] != '/' { start -= 1; }
    return path[start..end];
}

inline fn dirname(path: const u8[:]) -> const u8[:] {
    var end = path.len;
    while end > 1 && path[end - 1] == '/' { end -= 1; }
    if end == 0 { return "."; }
    if end == 1 && path[0] == '/' { return "/"; }
    while end > 0 && path[end - 1] != '/' { end -= 1; }
    if end == 0 { return "."; }
    while end > 1 && path[end - 1] == '/' { end -= 1; }
    return path[0..end];
}

inline fn extension(path: const u8[:]) -> const u8[:] {
    let base = basename(path);
    let n = base.len;
    if n <= 1 { return ""; }
    var i = n - 1;
    while i > 0 {
        if base[i] == '.' {
            if i == n - 1 { return ""; }
            return base[i + 1..n];
        }
        i -= 1;
    }
    return "";
}

inline fn stem(path: const u8[:]) -> const u8[:] {
    let base = basename(path);
    let n = base.len;
    if n <= 1 { return base; }
    var i = n - 1;
    while i > 0 {
        if base[i] == '.' {
            return base[0..i];
        }
        i -= 1;
    }
    return base;
}

inline fn with_extension(path: const u8[:], ext: const u8[:]) -> u8[>..] {
    let base = basename(path);
    var out: u8[>..] = [];
    if base.len == 0 || (base.len == 1 && base[0] == '/') {
        out.append(path);
        return out;
    }
    var end = path.len;
    while end > 0 && path[end - 1] == '/' { end -= 1; }
    let base_start = end - base.len;
    var dot = end;
    var i = end - 1;
    while i > base_start {
        if path[i] == '.' {
            dot = i;
            break;
        }
        i -= 1;
    }
    out.append(path[0..dot]);
    if ext.len > 0 {
        if ext[0] != '.' { out.push('.'); }
        out.append(ext);
    }
    return out;
}
