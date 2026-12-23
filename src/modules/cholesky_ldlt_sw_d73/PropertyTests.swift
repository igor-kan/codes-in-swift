@main
struct PropRunner_cholesky_ldlt_sw_d73 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let cases: [[[Double]]] = [
            [[6.0, 2.0], [2.0, 4.0]],
            [[9.0, 3.0, 0.0], [3.0, 5.0, 1.0], [0.0, 1.0, 4.0]]
        ]
        for a in cases {
            guard let f = LdltDecomp.factor(a) else { assertionFailure("factor"); continue }
            let n = a.count
            for i in 0..<n {
                for j in 0..<n {
                    var rec = 0.0
                    for k in 0..<n { rec += f.l[i][k] * f.d[k] * f.l[j][k] }
                    assert(abs(rec - a[i][j]) < 1e-9)
                }
            }
            let b = [Double](repeating: 1.0, count: n)
            guard let x = LdltDecomp.solve(a, b) else { assertionFailure("solve"); continue }
            for i in 0..<n {
                var ax = 0.0
                for j in 0..<n { ax += a[i][j] * x[j] }
                assert(abs(ax - b[i]) < 1e-9)
            }
        }
        print("cholesky_ldlt_sw_d73 prop ok")
    }
}
