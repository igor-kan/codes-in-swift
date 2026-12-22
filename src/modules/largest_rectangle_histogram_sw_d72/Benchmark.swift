import Foundation

@main
struct Bench_largest_rectangle_histogram_sw_d72 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("largest_rectangle_histogram_sw_d72 elapsed=\(elapsed) sink=\(sink)")
    }
}
