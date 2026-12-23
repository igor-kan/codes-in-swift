@main
struct PropRunner_kmp_search_sw_d1223 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let sc = KmpScanner()
        try verifyInvariant(sc.findAll(text: "aaaaaa", pattern: "aa").count == 5, "overlap count mismatch")
        print("kmp_search_sw_d1223 prop ok")
    }
}
