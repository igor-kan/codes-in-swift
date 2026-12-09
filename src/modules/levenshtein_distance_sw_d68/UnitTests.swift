@main
struct UnitRunner_levenshtein_distance_sw_d68 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Levenshtein.distance("", "") == 0)
        assert(Levenshtein.distance("abc", "abc") == 0)
        assert(Levenshtein.distance("kitten", "sitting") == 3)
        assert(Levenshtein.distance("flaw", "lawn") == 2)
        assert(Levenshtein.distance("", "abc") == 3)
        assert(Levenshtein.distance("abc", "") == 3)
        try verifyInvariant(true, "ok")
        print("levenshtein_distance_sw_d68 unit ok")
    }
}
