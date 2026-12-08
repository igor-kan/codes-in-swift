import Foundation

@main
struct Bench_extended_gcd_inverse_sw_d67 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("extended_gcd_inverse_sw_d67 elapsed=\(elapsed) sink=\(sink)")
    }
}
