import Foundation

@main
struct Bench_kabsch_umeyama_sw_d70 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("kabsch_umeyama_sw_d70 elapsed=\(elapsed) sink=\(sink)")
    }
}
