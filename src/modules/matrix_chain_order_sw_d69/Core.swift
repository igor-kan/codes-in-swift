public enum MatrixChain {
    public static func minMultiplications(_ dims: [Int]) -> Int {
        let n = dims.count - 1
        guard n > 0, dims.allSatisfy({ $0 > 0 }) else { return 0 }
        var dp = Array(repeating: [Int](repeating: 0, count: n), count: n)
        if n >= 2 {
            for len in 2...n {
                for i in 0...(n - len) {
                    let j = i + len - 1
                    dp[i][j] = Int.max / 4
                    for k in i..<j {
                        let cost = dp[i][k] + dp[k + 1][j] + dims[i] * dims[k + 1] * dims[j + 1]
                        if cost < dp[i][j] { dp[i][j] = cost }
                    }
                }
            }
        }
        return dp[0][n - 1]
    }
}
