import Foundation

@main
struct Bench_knapsack_01_dp_sw_d63 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("knapsack_01_dp_sw_d63 elapsed=\(elapsed) sink=\(sink)")
    }
}
