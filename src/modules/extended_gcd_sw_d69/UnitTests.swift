@main
struct UnitRunner_extended_gcd_sw_d69 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(ExtendedGcd.gcd(48, 18) == 6)
        assert(ExtendedGcd.gcd(17, 5) == 1)
        assert(ExtendedGcd.gcd(0, 5) == 5)
        let (g, x, y) = ExtendedGcd.bezout(48, 18)
        assert(g == 6 && 48 * x + 18 * y == g)
        try verifyInvariant(true, "ok")
        print("extended_gcd_sw_d69 unit ok")
    }
}
