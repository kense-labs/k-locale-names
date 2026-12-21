namespace locale_names_core;

inline fn is_surname_first(locale_id: i64) -> bool {
    return locale_id == 1 || locale_id == 2; // 1=zh, 2=ja
}
