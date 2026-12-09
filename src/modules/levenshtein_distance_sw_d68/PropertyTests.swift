@main
struct PropRunner_levenshtein_distance_sw_d68 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let pairs = [("", "x"), ("abc", "abd"), ("intention", "execution"), ("swift", "swift")]
        for (a, b) in pairs {
            assert(Levenshtein.distance(a, b) == Levenshtein.distance(b, a))
        }
        assert(Levenshtein.distance("intention", "execution") == 5)
        for s in ["", "a", "ab", "abc", "swift"] {
            assert(Levenshtein.distance(s, s) == 0)
            assert(Levenshtein.atMost(s, s, bound: 0))
        }
        print("levenshtein_distance_sw_d68 prop ok")
    }
}
