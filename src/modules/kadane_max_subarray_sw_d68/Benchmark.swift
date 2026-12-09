import Foundation

@main
struct Bench_kadane_max_subarray_sw_d68 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("kadane_max_subarray_sw_d68 elapsed=\(elapsed) sink=\(sink)")
    }
}
