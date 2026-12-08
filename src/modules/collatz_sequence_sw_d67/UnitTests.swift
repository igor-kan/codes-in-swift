@main
struct UnitRunner_collatz_sequence_sw_d67 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Collatz.sequenceLength(1) == 1)
        assert(Collatz.sequenceLength(6) == 9)
        assert(Collatz.steps(6) == 8)
        assert(Collatz.longestBelow(10) == 9)
        assert(Collatz.sequenceLength(27) == 112)
        try verifyInvariant(true, "ok")
        print("collatz_sequence_sw_d67 unit ok")
    }
}
