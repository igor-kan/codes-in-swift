import Foundation

@main
struct Bench_floyd_steinberg_dither_sw_d61 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("floyd_steinberg_dither_sw_d61 elapsed=\(elapsed) sink=\(sink)")
    }
}
