public enum MatrixChain {
    public static func minScalarMultiplications(_ dimensions: [Int]) -> Int {
        let n = dimensions.count - 1
        guard n > 0 else { return 0 }
        var dp = Array(repeating: [Int](repeating: 0, count: n), count: n)
        if n >= 2 {
            for len in 2...n {
                for i in 0...(n - len) {
                    let j = i + len - 1
                    var best = Int.max / 4
                    for k in i..<j {
                        let cost = dp[i][k] + dp[k + 1][j] + dimensions[i] * dimensions[k + 1] * dimensions[j + 1]
                        if cost < best { best = cost }
                    }
                    dp[i][j] = best
                }
            }
        }
        return dp[0][n - 1]
    }
}
