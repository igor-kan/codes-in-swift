public enum LdltDecomp {
    public struct Factors: Sendable {
        public let l: [[Double]]
        public let d: [Double]
    }

    public static func factor(_ a: [[Double]]) -> Factors? {
        let n = a.count
        if n == 0 { return nil }
        for row in a where row.count != n { return nil }
        var l = Array(repeating: Array(repeating: 0.0, count: n), count: n)
        for i in 0..<n { l[i][i] = 1.0 }
        var d = [Double](repeating: 0.0, count: n)
        for j in 0..<n {
            var s = a[j][j]
            if j > 0 {
                for k in 0..<j { s -= l[j][k] * l[j][k] * d[k] }
            }
            if abs(s) < 1e-14 { return nil }
            d[j] = s
            if j + 1 < n {
                for i in (j + 1)..<n {
                    var t = a[i][j]
                    if j > 0 {
                        for k in 0..<j { t -= l[i][k] * d[k] * l[j][k] }
                    }
                    l[i][j] = t / d[j]
                }
            }
        }
        return Factors(l: l, d: d)
    }

    public static func solve(_ a: [[Double]], _ b: [Double]) -> [Double]? {
        let n = a.count
        if b.count != n { return nil }
        guard let f = factor(a) else { return nil }
        var y = [Double](repeating: 0.0, count: n)
        for i in 0..<n {
            var s = b[i]
            if i > 0 {
                for k in 0..<i { s -= f.l[i][k] * y[k] }
            }
            y[i] = s
        }
        var z = [Double](repeating: 0.0, count: n)
        for i in 0..<n { z[i] = y[i] / f.d[i] }
        var x = [Double](repeating: 0.0, count: n)
        if n > 0 {
            for i in stride(from: n - 1, through: 0, by: -1) {
                var s = z[i]
                if i + 1 < n {
                    for k in (i + 1)..<n { s -= f.l[k][i] * x[k] }
                }
                x[i] = s
            }
        }
        return x
    }
}
