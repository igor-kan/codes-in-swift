public enum GaussSolve {
    public static func solve(_ matrix: [[Double]], _ rhs: [Double]) -> [Double]? {
        let n = matrix.count
        guard n > 0, rhs.count == n, matrix.allSatisfy({ $0.count == n }) else { return nil }
        var a = matrix
        var b = rhs
        for col in 0..<n {
            var pivot = col
            if col + 1 < n {
                for r in (col + 1)..<n where abs(a[r][col]) > abs(a[pivot][col]) {
                    pivot = r
                }
            }
            if abs(a[pivot][col]) < 1e-12 { return nil }
            if pivot != col {
                a.swapAt(pivot, col)
                b.swapAt(pivot, col)
            }
            for r in (col + 1)..<n {
                let factor = a[r][col] / a[col][col]
                if factor == 0 { continue }
                for c in col..<n {
                    a[r][c] -= factor * a[col][c]
                }
                b[r] -= factor * b[col]
            }
        }
        var x = [Double](repeating: 0, count: n)
        for row in stride(from: n - 1, through: 0, by: -1) {
            var sum = b[row]
            if row + 1 < n {
                for c in (row + 1)..<n {
                    sum -= a[row][c] * x[c]
                }
            }
            x[row] = sum / a[row][row]
        }
        return x
    }
}
