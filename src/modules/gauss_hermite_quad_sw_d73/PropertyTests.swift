@main
struct PropRunner_gauss_hermite_quad_sw_d73 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let sq = Double.pi.squareRoot()
        let expected = [sq, 0.0, 0.5 * sq, 0.0, 0.75 * sq, 0.0]
        for deg in 0...5 {
            let value = GaussHermite.integrate { x in
                var p = 1.0
                if deg > 0 {
                    for _ in 0..<deg { p *= x }
                }
                return p
            }
            assert(abs(value - expected[deg]) < 1e-11)
        }
        let w = GaussHermite.weights()
        let total = w.reduce(0.0, +)
        assert(abs(total - sq) < 1e-12)
        let nodes = GaussHermite.nodes()
        assert(abs(nodes[0] + nodes[2]) < 1e-14)
        print("gauss_hermite_quad_sw_d73 prop ok")
    }
}
