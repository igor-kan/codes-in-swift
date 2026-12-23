public enum BareissDet {
    public static func det(_ a: [[Double]]) -> Double? {
        let n = a.count
        if n == 0 { return nil }
        for row in a where row.count != n { return nil }
        var m = a
        var sign = 1.0
        var prev = 1.0
        if n > 1 {
            for k in 0..<(n - 1) {
                var pivot = k
                for r in (k + 1)..<n {
                    if abs(m[r][k]) > abs(m[pivot][k]) { pivot = r }
                }
                if abs(m[pivot][k]) < 1e-14 { return 0.0 }
                if pivot != k {
                    m.swapAt(k, pivot)
                    sign = -sign
                }
                let p = m[k][k]
                for i in (k + 1)..<n {
                    for j in (k + 1)..<n {
                        m[i][j] = (m[i][j] * p - m[i][k] * m[k][j]) / prev
                    }
                }
                for i in (k + 1)..<n { m[i][k] = 0.0 }
                prev = p
            }
        }
        return sign * m[n - 1][n - 1]
    }
}
