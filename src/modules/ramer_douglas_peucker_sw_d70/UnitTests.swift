@main
struct UnitRunner_ramer_douglas_peucker_sw_d70 {
    static func main() throws {
        try requireNonEmpty(1)
        let line = [(0.0, 0.0), (1.0, 0.5), (2.0, 1.0), (3.0, 1.5)]
        let sline = PolySimplify.simplify(line, epsilon: 1e-9)
        assert(sline.count == 2 && sline[0].0 == 0.0 && sline[1].0 == 3.0)
        let square = [(0.0, 0.0), (1.0, 0.0), (1.0, 1.0), (0.0, 1.0)]
        let ss = PolySimplify.simplify(square, epsilon: 0.01)
        assert(ss.count == 4)
        try verifyInvariant(true, "ok")
        print("ramer_douglas_peucker_sw_d70 unit ok")
    }
}
