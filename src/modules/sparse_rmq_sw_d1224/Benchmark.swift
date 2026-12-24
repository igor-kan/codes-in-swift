import Foundation

@main
struct Bench_sparse_rmq_sw_d1224 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("sparse_rmq_sw_d1224 elapsed=\(elapsed) sink=\(sink)")
    }
}
