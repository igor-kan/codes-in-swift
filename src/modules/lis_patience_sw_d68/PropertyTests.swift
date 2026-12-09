@main
struct PropRunner_lis_patience_sw_d68 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let cases: [[Int]] = [[3, 1, 4, 1, 5, 9, 2, 6], [1, 3, 2, 4, 5], [7, 7, 7], [2, 1, 4, 3, 6, 5]]
        for values in cases {
            let base = LongestIncreasingSubsequence.length(values)
            assert(base >= 0 && base <= values.count)
            let extended = values + [values.max()! + 1]
            assert(LongestIncreasingSubsequence.length(extended) >= base)
        }
        assert(LongestIncreasingSubsequence.isStrictlyIncreasing([1, 2, 3]))
        assert(!LongestIncreasingSubsequence.isStrictlyIncreasing([1, 1, 2]))
        print("lis_patience_sw_d68 prop ok")
    }
}
