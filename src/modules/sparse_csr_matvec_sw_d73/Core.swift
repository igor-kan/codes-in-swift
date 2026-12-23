public struct SparseCsr: Sendable {
    public let rows: Int
    public let cols: Int
    public let rowPtr: [Int]
    public let colIdx: [Int]
    public let vals: [Double]

    public init(_ a: [[Double]]) {
        let r = a.count
        let c = r == 0 ? 0 : a[0].count
        var ptr = [Int](repeating: 0, count: r + 1)
        var colsOut = [Int]()
        var valsOut = [Double]()
        for i in 0..<r {
            for j in 0..<c {
                if a[i][j] != 0.0 {
                    colsOut.append(j)
                    valsOut.append(a[i][j])
                }
            }
            ptr[i + 1] = colsOut.count
        }
        self.rows = r
        self.cols = c
        self.rowPtr = ptr
        self.colIdx = colsOut
        self.vals = valsOut
    }

    public func matVec(_ x: [Double]) -> [Double]? {
        if x.count != cols { return nil }
        var out = [Double](repeating: 0.0, count: rows)
        for i in 0..<rows {
            var sum = 0.0
            if rowPtr[i] < rowPtr[i + 1] {
                for k in rowPtr[i]..<rowPtr[i + 1] {
                    sum += vals[k] * x[colIdx[k]]
                }
            }
            out[i] = sum
        }
        return out
    }
}
