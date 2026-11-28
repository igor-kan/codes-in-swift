import Foundation

@main
struct Bench_ternary_search_unimodal_sw_d61 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("ternary_search_unimodal_sw_d61 elapsed=\(elapsed) sink=\(sink)")
    }
}
