import Foundation

@main
struct Bench_verhoeff_checksum_sw_d66 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("verhoeff_checksum_sw_d66 elapsed=\(elapsed) sink=\(sink)")
    }
}
