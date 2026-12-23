@main
struct UnitRunner_permutation_rank_unrank_sw_d73 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(PermutationRank.rank([2, 0, 1]) == 4)
        assert(PermutationRank.unrank(n: 3, rank: 4) == [2, 0, 1])
        assert(PermutationRank.rank([0, 1, 2]) == 0)
        assert(PermutationRank.rank([2, 1, 0]) == 5)
        assert(PermutationRank.unrank(n: 0, rank: 0) == [])
        assert(PermutationRank.unrank(n: 3, rank: 6) == nil)
        try verifyInvariant(true, "ok")
        print("permutation_rank_unrank_sw_d73 unit ok")
    }
}
