@main
struct UnitRunner_pollard_pm1_factor_sw_d72 {
    static func main() throws {
        try requireNonEmpty(1)
        let f8051 = PollardPMinus1.factor(8051, bound: 64)
        assert(f8051 == 83 || f8051 == 97)
        assert(PollardPMinus1.factor(15) == 3)
        assert(PollardPMinus1.factor(77) == 7)
        assert(PollardPMinus1.factor(49) == 7)
        assert(PollardPMinus1.factor(2) == 2)
        assert(PollardPMinus1.factor(1) == nil)
        assert(PollardPMinus1.factor(101, bound: 64) == nil)
        try verifyInvariant(true, "ok")
        print("pollard_pm1_factor_sw_d72 unit ok")
    }
}
