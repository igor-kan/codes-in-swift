@main
struct PropRunner_jaro_winkler_similarity_sw_d66 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let symmetricPairs = [("MARTHA", "MARHTA"), ("abc", "abc"), ("abc", "xyz"), ("", ""), ("DIXON", "DIXON")]
        for (a, b) in symmetricPairs {
            let forward = JaroWinkler.jaro(a, b)
            let backward = JaroWinkler.jaro(b, a)
            assert(abs(forward - backward) < 1e-12)
            assert(forward >= 0.0 && forward <= 1.0)
            assert(JaroWinkler.winkler(a, b) >= forward - 1e-12)
            assert(abs(JaroWinkler.winkler(a, b) - JaroWinkler.winkler(b, a)) < 1e-12)
        }
        let varied = [("DWAYNE", "DUANE"), ("DIXON", "DICKSONX")]
        for (a, b) in varied {
            let score = JaroWinkler.jaro(a, b)
            assert(score >= 0.0 && score <= 1.0)
            assert(JaroWinkler.winkler(a, b) >= score - 1e-12)
        }
        assert(JaroWinkler.winkler("abc", "abc") == 1.0)
        print("jaro_winkler_similarity_sw_d66 prop ok")
    }
}
