import Foundation

@main
struct Bench_rotated_binary_search_sw_d63 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("rotated_binary_search_sw_d63 elapsed=\(elapsed) sink=\(sink)")
    }
}
