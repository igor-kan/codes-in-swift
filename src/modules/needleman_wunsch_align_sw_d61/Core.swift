public enum NeedlemanWunsch {
    public struct Result: Sendable, Equatable {
        public let score: Int
        public let alignedA: String
        public let alignedB: String
        public init(score: Int, alignedA: String, alignedB: String) {
            self.score = score
            self.alignedA = alignedA
            self.alignedB = alignedB
        }
    }

    public static func align(_ a: String, _ b: String, match: Int = 2, mismatch: Int = -1, gap: Int = -2) -> Result {
        let x = Array(a)
        let y = Array(b)
        let n = x.count
        let m = y.count
        var dp = Array(repeating: Array(repeating: 0, count: m + 1), count: n + 1)
        if n > 0 {
            for i in 1...n {
                dp[i][0] = dp[i - 1][0] + gap
            }
        }
        if m > 0 {
            for j in 1...m {
                dp[0][j] = dp[0][j - 1] + gap
            }
        }
        if n > 0 && m > 0 {
            for i in 1...n {
                for j in 1...m {
                    let substitute = x[i - 1] == y[j - 1] ? match : mismatch
                    let diagonal = dp[i - 1][j - 1] + substitute
                    let vertical = dp[i - 1][j] + gap
                    let horizontal = dp[i][j - 1] + gap
                    dp[i][j] = max(diagonal, max(vertical, horizontal))
                }
            }
        }
        var i = n
        var j = m
        var outA = [Character]()
        var outB = [Character]()
        while i > 0 || j > 0 {
            if i > 0 && j > 0 {
                let substitute = x[i - 1] == y[j - 1] ? match : mismatch
                if dp[i][j] == dp[i - 1][j - 1] + substitute {
                    outA.append(x[i - 1])
                    outB.append(y[j - 1])
                    i -= 1
                    j -= 1
                    continue
                }
            }
            if i > 0 && dp[i][j] == dp[i - 1][j] + gap {
                outA.append(x[i - 1])
                outB.append("-")
                i -= 1
            } else {
                outA.append("-")
                outB.append(y[j - 1])
                j -= 1
            }
        }
        return Result(score: dp[n][m], alignedA: String(outA.reversed()), alignedB: String(outB.reversed()))
    }
}
