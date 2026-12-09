import Foundation

@main
struct Bench_lis_patience_sw_d68 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("lis_patience_sw_d68 elapsed=\(elapsed) sink=\(sink)")
    }
}
