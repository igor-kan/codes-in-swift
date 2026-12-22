@main
struct PropRunner_pollard_pm1_factor_sw_d72 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let composites: [UInt64] = [15, 21, 35, 77, 91, 143, 221, 8051]
        for c in composites {
            guard let f = PollardPMinus1.factor(c, bound: 64) else {
                assertionFailure("expected factor for \(c)")
                continue
            }
            assert(f > 1 && f < c && c % f == 0)
            let other = c / f
            assert(other > 0 && f * other == c)
        }
        assert(PollardPMinus1.factor(13, bound: 64) == nil)
        assert(PollardPMinus1.factor(29, bound: 64) == nil)
        print("pollard_pm1_factor_sw_d72 prop ok")
    }
}
