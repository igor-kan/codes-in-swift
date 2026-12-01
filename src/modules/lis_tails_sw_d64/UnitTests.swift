@main
struct UnitRunner_lis_tails_sw_d64 {
    static func main() throws {
        try requireNonEmpty(1)
        let outcome = LongestIncreasing.solve([10, 9, 2, 5, 3, 7, 101, 18])
        assert(outcome.length == 4)
        assert(outcome.sequence.count == 4)
        assert(outcome.sequence == [2, 3, 7, 18])
        try verifyInvariant(true, "ok")
        print("lis_tails_sw_d64 unit ok")
    }
}
