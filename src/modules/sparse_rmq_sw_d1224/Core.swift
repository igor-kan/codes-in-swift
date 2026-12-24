public struct SparseRmq: Sendable, TaggedAlgorithm {
    private let lg: [Int]
    private let st: [[Int]]
    public init(_ values: [Int]) {
        let n = values.count
        var lgArr = Array(repeating: 0, count: n + 1)
        if n >= 2 { for i in 2...n { lgArr[i] = lgArr[i >> 1] + 1 } }
        let levels = lgArr[n] + 1
        var table = Array(repeating: Array(repeating: 0, count: n), count: levels)
        table[0] = values
        if levels > 1 {
            for k in 1..<levels {
                let half = 1 << (k - 1)
                let limit = n - (1 << k)
                if limit >= 0 {
                    for i in 0...limit { table[k][i] = min(table[k - 1][i], table[k - 1][i + half]) }
                }
            }
        }
        self.lg = lgArr; self.st = table
    }
    public func query(_ l: Int, _ r: Int) -> Int {
        let k = lg[r - l + 1]
        return min(st[k][l], st[k][r + 1 - (1 << k)])
    }
}
