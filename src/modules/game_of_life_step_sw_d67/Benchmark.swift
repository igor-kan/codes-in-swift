import Foundation

@main
struct Bench_game_of_life_step_sw_d67 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("game_of_life_step_sw_d67 elapsed=\(elapsed) sink=\(sink)")
    }
}
