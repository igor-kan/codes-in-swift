import Foundation

@main
struct Bench_fenwick_sw_d1223 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("fenwick_sw_d1223 elapsed=\(elapsed) sink=\(sink)")
    }
}
