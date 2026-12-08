@main
struct UnitRunner_extended_gcd_inverse_sw_d67 {
    static func main() throws {
        try requireNonEmpty(1)
        let r = ExtendedGCD.compute(240, 46)
        assert(r.gcd == 2)
        assert(240 * r.x + 46 * r.y == 2)
        assert(ExtendedGCD.compute(30, 18).gcd == 6)
        assert(ExtendedGCD.inverse(3, modulus: 11) == 4)
        assert(ExtendedGCD.inverse(10, modulus: 17) == 12)
        assert(ExtendedGCD.inverse(6, modulus: 9) == nil)
        try verifyInvariant(true, "ok")
        print("extended_gcd_inverse_sw_d67 unit ok")
    }
}
