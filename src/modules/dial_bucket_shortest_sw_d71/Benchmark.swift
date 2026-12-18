import Foundation

@main
struct Bench_dial_bucket_shortest_sw_d71 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("dial_bucket_shortest_sw_d71 elapsed=\(elapsed) sink=\(sink)")
    }
}
