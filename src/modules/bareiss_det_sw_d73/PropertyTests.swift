@main
struct PropRunner_bareiss_det_sw_d73 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let cases: [([[Double]], Double)] = [
            ([[2.0, 0.0], [0.0, 3.0]], 6.0),
            ([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]], -3.0),
            ([[0.0, 1.0], [1.0, 0.0]], -1.0)
        ]
        for (mat, expected) in cases {
            guard let d = BareissDet.det(mat) else { assertionFailure("det"); continue }
            assert(abs(d - expected) < 1e-8)
        }
        let base = [[3.0, 1.0, 0.0], [1.0, 4.0, 1.0], [0.0, 1.0, 5.0]]
        let swapped = [base[1], base[0], base[2]]
        guard let db = BareissDet.det(base), let ds = BareissDet.det(swapped) else { assertionFailure("det"); return }
        assert(abs(ds + db) < 1e-9)
        print("bareiss_det_sw_d73 prop ok")
    }
}
