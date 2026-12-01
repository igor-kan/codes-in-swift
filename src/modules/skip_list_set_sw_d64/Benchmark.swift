import Foundation

@main
struct Bench_skip_list_set_sw_d64 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("skip_list_set_sw_d64 elapsed=\(elapsed) sink=\(sink)")
    }
}
