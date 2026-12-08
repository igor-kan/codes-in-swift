@main
struct PropRunner_extended_gcd_inverse_sw_d67 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        for (a, m) in [(3, 7), (5, 12), (7, 40), (11, 26)] {
            if let inv = ExtendedGCD.inverse(a, modulus: m) {
                assert((a * inv) % m == 1)
                assert(inv >= 0 && inv < m)
            }
        }
        let r = ExtendedGCD.compute(1071, 462)
        assert(r.gcd == 21)
        assert(1071 * r.x + 462 * r.y == 21)
        assert(ExtendedGCD.compute(0, 5).gcd == 5)
        print("extended_gcd_inverse_sw_d67 prop ok")
    }
}
