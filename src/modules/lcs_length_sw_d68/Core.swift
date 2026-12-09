public enum LongestCommonSubsequence {
    public static func length(_ a: String, _ b: String) -> Int {
        let lhs = Array(a)
        let rhs = Array(b)
        if lhs.isEmpty || rhs.isEmpty { return 0 }
        var dp = [Int](repeating: 0, count: rhs.count + 1)
        for i in 1...lhs.count {
            var diagonal = 0
            for j in 1...rhs.count {
                let up = dp[j]
                if lhs[i - 1] == rhs[j - 1] {
                    dp[j] = diagonal + 1
                } else {
                    dp[j] = max(up, dp[j - 1])
                }
                diagonal = up
            }
        }
        return dp[rhs.count]
    }

    public static func isSubsequence(_ a: String, _ b: String) -> Bool {
        return length(a, b) == a.count
    }
}
