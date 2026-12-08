@main
struct PropRunner_collatz_sequence_sw_d67 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        for n in 1...200 {
            let len = Collatz.sequenceLength(n)
            assert(len >= 1)
            assert(Collatz.steps(n) == len - 1)
        }
        assert(Collatz.sequenceLength(0) == 0)
        assert(Collatz.steps(0) == 0)
        assert(Collatz.longestBelow(1) == 1)
        print("collatz_sequence_sw_d67 prop ok")
    }
}
