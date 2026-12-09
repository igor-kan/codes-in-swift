@main
struct UnitRunner_lcs_length_sw_d68 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(LongestCommonSubsequence.length("", "abc") == 0)
        assert(LongestCommonSubsequence.length("abc", "abc") == 3)
        assert(LongestCommonSubsequence.length("ABCBDAB", "BDCABA") == 4)
        assert(LongestCommonSubsequence.length("AGGTAB", "GXTXAYB") == 4)
        assert(LongestCommonSubsequence.length("abc", "def") == 0)
        try verifyInvariant(true, "ok")
        print("lcs_length_sw_d68 unit ok")
    }
}
