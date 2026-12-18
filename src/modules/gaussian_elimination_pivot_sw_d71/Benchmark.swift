import Foundation

@main
struct Bench_gaussian_elimination_pivot_sw_d71 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("gaussian_elimination_pivot_sw_d71 elapsed=\(elapsed) sink=\(sink)")
    }
}
