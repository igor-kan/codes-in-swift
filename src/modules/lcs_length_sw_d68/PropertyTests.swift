@main
struct PropRunner_lcs_length_sw_d68 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let pairs = [("ABCBDAB", "BDCABA"), ("hello", "yellow"), ("", "x"), ("abc", "cba")]
        for (a, b) in pairs {
            let l = LongestCommonSubsequence.length(a, b)
            assert(l == LongestCommonSubsequence.length(b, a))
            assert(l <= a.count && l <= b.count)
        }
        assert(LongestCommonSubsequence.length("abcdef", "abcdef") == 6)
        assert(LongestCommonSubsequence.isSubsequence("ace", "abcdef"))
        print("lcs_length_sw_d68 prop ok")
    }
}
