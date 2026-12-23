@main
struct UnitRunner_cholesky_ldlt_sw_d73 {
    static func main() throws {
        try requireNonEmpty(1)
        let a = [[4.0, 1.0], [1.0, 3.0]]
        guard let f = LdltDecomp.factor(a) else { assertionFailure("factor"); return }
        assert(abs(f.d[0] - 4.0) < 1e-12)
        assert(abs(f.d[1] - 2.75) < 1e-12)
        assert(abs(f.l[1][0] - 0.25) < 1e-12)
        guard let x = LdltDecomp.solve(a, [9.0, 5.0]) else { assertionFailure("solve"); return }
        assert(abs(x[0] - 2.0) < 1e-12)
        assert(abs(x[1] - 1.0) < 1e-12)
        assert(LdltDecomp.factor([[1.0, 2.0], [2.0, 1.0]]) == nil)
        try verifyInvariant(true, "ok")
        print("cholesky_ldlt_sw_d73 unit ok")
    }
}
