import Foundation

@main
struct Bench_brent_cycle_detect_sw_d62 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("brent_cycle_detect_sw_d62 elapsed=\(elapsed) sink=\(sink)")
    }
}
