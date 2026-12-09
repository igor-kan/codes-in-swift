@main
struct UnitRunner_lis_patience_sw_d68 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(LongestIncreasingSubsequence.length([]) == 0)
        assert(LongestIncreasingSubsequence.length([10, 9, 2, 5, 3, 7, 101, 18]) == 4)
        assert(LongestIncreasingSubsequence.length([1, 2, 3, 4]) == 4)
        assert(LongestIncreasingSubsequence.length([4, 3, 2, 1]) == 1)
        assert(LongestIncreasingSubsequence.length([5]) == 1)
        try verifyInvariant(true, "ok")
        print("lis_patience_sw_d68 unit ok")
    }
}
