public struct SegSumTree: Sendable, TaggedAlgorithm {
    private let sz: Int
    private var tree: [Int]
    public init(_ values: [Int]) {
        var p = 1; while p < values.count { p <<= 1 }
        self.sz = p
        self.tree = Array(repeating: 0, count: 2 * p)
        for i in 0..<values.count { self.tree[p + i] = values[i] }
        for i in stride(from: p - 1, through: 1, by: -1) {
            self.tree[i] = self.tree[i << 1] + self.tree[(i << 1) | 1]
        }
    }
    public mutating func set(_ idx: Int, _ val: Int) {
        var i = sz + idx; tree[i] = val; i >>= 1
        while i >= 1 { tree[i] = tree[i << 1] + tree[(i << 1) | 1]; i >>= 1 }
    }
    public func querySum(_ l: Int, _ r: Int) -> Int {
        var L = l + sz, R = r + sz, s = 0
        while L < R {
            if (L & 1) == 1 { s += tree[L]; L += 1 }
            if (R & 1) == 1 { R -= 1; s += tree[R] }
            L >>= 1; R >>= 1
        }
        return s
    }
}
