import Foundation

@main
struct Bench_egg_drop_sw_d69 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("egg_drop_sw_d69 elapsed=\(elapsed) sink=\(sink)")
    }
}
