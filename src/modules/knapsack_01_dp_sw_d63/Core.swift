public enum Knapsack {
    public struct Result: Sendable, Equatable {
        public let bestValue: Int
        public let chosen: [Int]
        public init(bestValue: Int, chosen: [Int]) {
            self.bestValue = bestValue
            self.chosen = chosen
        }
    }

    public static func solve(weights: [Int], values: [Int], capacity: Int) -> Result {
        guard weights.count == values.count,
              capacity >= 0,
              weights.allSatisfy({ $0 >= 0 }) else {
            return Result(bestValue: 0, chosen: [])
        }
        let n = weights.count
        var dp = Array(repeating: Array(repeating: 0, count: capacity + 1), count: n + 1)
        if n > 0 {
            for i in 1...n {
                let w = weights[i - 1]
                let v = values[i - 1]
                for c in 0...capacity {
                    dp[i][c] = dp[i - 1][c]
                    if w <= c {
                        dp[i][c] = max(dp[i][c], dp[i - 1][c - w] + v)
                    }
                }
            }
        }
        var chosen: [Int] = []
        var remaining = capacity
        if n > 0 {
            for i in stride(from: n, through: 1, by: -1) {
                if dp[i][remaining] != dp[i - 1][remaining] {
                    chosen.append(i - 1)
                    remaining -= weights[i - 1]
                }
            }
        }
        let ordered = Array(chosen.reversed())
        return Result(bestValue: dp[n][capacity], chosen: ordered)
    }
}
