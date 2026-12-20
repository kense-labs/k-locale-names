import std;
import locale_names from "..";

fn main() {
    let zh = locale_names::order_name(1, "Ming", "Li");
    assert(zh.ok && zh.surname_first && zh.full_name[..] == "LiMing");

    let bad = locale_names::order_name(0, "", "Lin");
    assert(!bad.ok && bad.rc == 1);
    assert(locale_names::names_diagnostic(bad.rc) == "invalid_name_or_locale");

    let en = locale_names::order_name(0, "Ada", "Lovelace");
    assert(en.ok && !en.surname_first && en.full_name[..] == "Ada Lovelace");
    print("E2E OK");
}
