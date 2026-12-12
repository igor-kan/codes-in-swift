@main
struct PropRunner_ramer_douglas_peucker_sw_d70 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let zig = [(0.0, 0.0), (1.0, 2.0), (2.0, 0.0), (3.0, 2.0), (4.0, 0.0)]
        let sz = PolySimplify.simplify(zig, epsilon: 0.5)
        assert(sz.count == 5)
        let two = PolySimplify.simplify([(0.0, 0.0), (1.0, 1.0)], epsilon: 0.1)
        assert(two.count == 2)
        print("ramer_douglas_peucker_sw_d70 prop ok")
    }
}
