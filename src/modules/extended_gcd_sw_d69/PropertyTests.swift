@main
struct PropRunner_extended_gcd_sw_d69 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let pairs = [(17, 5), (270, 192), (99, 78), (13, 7)]
        for (a, b) in pairs {
            let (g, x, y) = ExtendedGcd.bezout(a, b)
            assert(a * x + b * y == g)
            assert(a % g == 0 && b % g == 0)
            assert(g == ExtendedGcd.gcd(a, b))
        }
        assert(ExtendedGcd.gcd(7, 0) == 7)
        assert(ExtendedGcd.bezout(5, 0).g == 5)
        print("extended_gcd_sw_d69 prop ok")
    }
}
