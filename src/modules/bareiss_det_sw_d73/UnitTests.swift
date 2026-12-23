@main
struct UnitRunner_bareiss_det_sw_d73 {
    static func main() throws {
        try requireNonEmpty(1)
        guard let d1 = BareissDet.det([[4.0, 7.0], [2.0, 6.0]]) else { assertionFailure("det"); return }
        assert(abs(d1 - 10.0) < 1e-9)
        guard let d2 = BareissDet.det([[6.0, 1.0, 1.0], [4.0, -2.0, 5.0], [2.0, 8.0, 7.0]]) else { assertionFailure("det"); return }
        assert(abs(d2 + 306.0) < 1e-9)
        guard let d3 = BareissDet.det([[1.0, 2.0], [2.0, 4.0]]) else { assertionFailure("det"); return }
        assert(abs(d3) < 1e-12)
        assert(BareissDet.det([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]]) == nil)
        try verifyInvariant(true, "ok")
        print("bareiss_det_sw_d73 unit ok")
    }
}
