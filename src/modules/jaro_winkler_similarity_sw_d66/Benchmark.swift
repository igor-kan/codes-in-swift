import Foundation

@main
struct Bench_jaro_winkler_similarity_sw_d66 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("jaro_winkler_similarity_sw_d66 elapsed=\(elapsed) sink=\(sink)")
    }
}
