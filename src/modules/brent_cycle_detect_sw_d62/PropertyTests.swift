@main
struct PropRunner_brent_cycle_detect_sw_d62 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let tail = BrentCycle.detect(start: 1) { x in x < 3 ? x + 1 : 3 }
        assert(tail.mu == 2 && tail.lambda == 1)
        let chaotic = BrentCycle.detect(start: 2) { x in (x * x + 1) % 97 }
        assert(chaotic.lambda > 0 && chaotic.lambda <= 97)
        assert(chaotic.mu >= 0)
        let periodThree = BrentCycle.detect(start: 10) { x in x % 3 }
        assert(periodThree.lambda == 3)
        print("brent_cycle_detect_sw_d62 prop ok")
    }
}
