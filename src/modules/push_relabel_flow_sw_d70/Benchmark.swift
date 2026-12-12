import Foundation

@main
struct Bench_push_relabel_flow_sw_d70 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("push_relabel_flow_sw_d70 elapsed=\(elapsed) sink=\(sink)")
    }
}
