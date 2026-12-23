@main
struct UnitRunner_kmp_search_sw_d1223 {
    static func main() throws {
        try requireNonEmpty(1)
        let sc = KmpScanner()
        try verifyInvariant(sc.findAll(text: "ababaababa", pattern: "aba") == [0, 2, 5, 7], "kmp hits mismatch")
        try verifyInvariant(true, "ok")
        print("kmp_search_sw_d1223 unit ok")
    }
}
