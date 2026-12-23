@main
struct PropRunner_permutation_rank_unrank_sw_d73 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let n = 5
        var fact = 1
        for k in 2...n { fact *= k }
        for r in 0..<fact {
            guard let perm = PermutationRank.unrank(n: n, rank: r) else { assertionFailure("unrank"); continue }
            assert(PermutationRank.rank(perm) == r)
            assert(Set(perm).count == n)
            for v in perm { assert(v >= 0 && v < n) }
        }
        let identity = Array(0..<4)
        assert(PermutationRank.rank(identity) == 0)
        assert(PermutationRank.unrank(n: 4, rank: 0) == identity)
        print("permutation_rank_unrank_sw_d73 prop ok")
    }
}
