@main
struct UnitRunner_brent_cycle_detect_sw_d62 {
    static func main() throws {
        try requireNonEmpty(1)
        let fixed = BrentCycle.detect(start: 5) { _ in 7 }
        assert(fixed.mu == 1 && fixed.lambda == 1)
        let wheel = BrentCycle.detect(start: 0) { x in (x + 1) % 5 }
        assert(wheel.lambda == 5 && wheel.mu == 0)
        try verifyInvariant(true, "ok")
        print("brent_cycle_detect_sw_d62 unit ok")
    }
}
