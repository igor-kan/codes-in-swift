import Foundation

@main
struct Bench_persistent_order_tree_sw_d65 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("persistent_order_tree_sw_d65 elapsed=\(elapsed) sink=\(sink)")
    }
}
