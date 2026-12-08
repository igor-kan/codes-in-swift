@main
struct UnitRunner_jaro_winkler_similarity_sw_d66 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(abs(JaroWinkler.jaro("MARTHA", "MARHTA") - 0.9444444444444445) < 1e-9)
        assert(abs(JaroWinkler.winkler("MARTHA", "MARHTA") - 0.9611111111111111) < 1e-9)
        assert(JaroWinkler.jaro("abc", "abc") == 1.0)
        assert(JaroWinkler.jaro("abc", "xyz") == 0.0)
        assert(JaroWinkler.jaro("", "") == 1.0)
        assert(JaroWinkler.jaro("", "abc") == 0.0)
        try verifyInvariant(true, "ok")
        print("jaro_winkler_similarity_sw_d66 unit ok")
    }
}
