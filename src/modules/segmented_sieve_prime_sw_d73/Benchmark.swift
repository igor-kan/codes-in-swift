import Foundation

@main
struct Bench_segmented_sieve_prime_sw_d73 {
    static func main() {
        let clock = ContinuousClock()
        var sink = 0
        let elapsed = clock.measure {
            for i in 0..<1000 {
                sink &+= i ^ Int(fastByteXor("bench"))
            }
        }
        print("segmented_sieve_prime_sw_d73 elapsed=\(elapsed) sink=\(sink)")
    }
}
