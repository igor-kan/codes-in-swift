@main
struct UnitRunner_gauss_hermite_quad_sw_d73 {
    static func main() throws {
        try requireNonEmpty(1)
        let sq = Double.pi.squareRoot()
        assert(abs(GaussHermite.integrate { _ in 1.0 } - sq) < 1e-12)
        assert(abs(GaussHermite.integrate { $0 * $0 } - 0.5 * sq) < 1e-12)
        assert(abs(GaussHermite.integrate { $0 * $0 * $0 * $0 } - 0.75 * sq) < 1e-12)
        assert(abs(GaussHermite.integrate { $0 * $0 * $0 }) < 1e-12)
        let n = GaussHermite.nodes()
        assert(n.count == 3 && abs(n[0] + n[2]) < 1e-14)
        try verifyInvariant(true, "ok")
        print("gauss_hermite_quad_sw_d73 unit ok")
    }
}
