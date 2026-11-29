import Foundation

@main
struct Bench_meet_in_middle_subset_sw_d62 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("meet_in_middle_subset_sw_d62 elapsed=\(elapsed) sink=\(sink)")
    }
}
