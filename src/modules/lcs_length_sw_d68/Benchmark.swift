import Foundation

@main
struct Bench_lcs_length_sw_d68 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("lcs_length_sw_d68 elapsed=\(elapsed) sink=\(sink)")
    }
}
