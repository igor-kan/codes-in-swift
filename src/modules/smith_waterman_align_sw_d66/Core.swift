public struct SmithWatermanResult: Sendable {
    public let score: Int
    public let startA: Int
    public let startB: Int
    public let endA: Int
    public let endB: Int

    public init(score: Int, startA: Int, startB: Int, endA: Int, endB: Int) {
        self.score = score
        self.startA = startA
        self.startB = startB
        self.endA = endA
        self.endB = endB
    }
}

public enum SmithWaterman {
    public static func align(
        _ first: String,
        _ second: String,
        match: Int = 3,
        mismatch: Int = -1,
        gap: Int = -2
    ) -> SmithWatermanResult {
        let a = Array(first)
        let b = Array(second)
        let rows = a.count
        let cols = b.count
        var dp = Array(repeating: [Int](repeating: 0, count: cols + 1), count: rows + 1)
        var best = 0
        var bestRow = 0
        var bestCol = 0
        if rows > 0 && cols > 0 {
            for i in 1...rows {
                for j in 1...cols {
                    let substitution = a[i - 1] == b[j - 1] ? match : mismatch
                    let diagonal = dp[i - 1][j - 1] + substitution
                    let upward = dp[i - 1][j] + gap
                    let leftward = dp[i][j - 1] + gap
                    var value = max(0, diagonal)
                    value = max(value, upward)
                    value = max(value, leftward)
                    dp[i][j] = value
                    if value > best {
                        best = value
                        bestRow = i
                        bestCol = j
                    }
                }
            }
        }
        var row = bestRow
        var col = bestCol
        while row > 0 && col > 0 && dp[row][col] > 0 {
            let substitution = a[row - 1] == b[col - 1] ? match : mismatch
            if dp[row][col] == dp[row - 1][col - 1] + substitution {
                row -= 1
                col -= 1
            } else if dp[row][col] == dp[row - 1][col] + gap {
                row -= 1
            } else {
                col -= 1
            }
        }
        return SmithWatermanResult(score: best, startA: row, startB: col, endA: bestRow, endB: bestCol)
    }
}
