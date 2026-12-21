namespace locale_names;

import std;
import .internal.locale_names_core;

struct OrderedName {
    ok:            bool     = false,
    rc:            i64      = 0,
    surname_first: bool     = false,
    full_name:     u8[..63] = "",
}

inline fn names_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_name_or_locale"; }
    return "unknown_error";
}

// locale_id: 0=en, 1=zh, 2=ja
inline fn order_name(locale_id: i64, given: const u8[:], family: const u8[:]) -> OrderedName {
    if locale_id < 0 || locale_id > 2 || given.len == 0 || family.len == 0 || given.len + family.len + 1 > 63 {
        return OrderedName { ok: false, rc: 1, .. };
    }
    let surname_first = locale_names_core::is_surname_first(locale_id);
    var out: u8[>..] = [];
    if surname_first {
        out.append(family);
        out.append(given);
    } else {
        out.append(given);
        out.push(32);
        out.append(family);
    }
    var res = OrderedName { ok: true, rc: 0, surname_first: surname_first, .. };
    res.full_name = out[..];
    return res;
}
