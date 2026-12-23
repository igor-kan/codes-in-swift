@main
struct PropRunner_segmented_sieve_prime_sw_d73 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let windows: [(Int, Int)] = [(50, 100), (100, 200), (1000, 1100), (10000, 10080)]
        for (lo, hi) in windows {
            let primes = SegmentedSieve.primes(low: lo, high: hi)
            var prev = lo - 1
            for p in primes {
                assert(p >= lo && p <= hi && p > prev)
                prev = p
                var d = 2
                while d * d <= p {
                    assert(p % d != 0)
                    d += 1
                }
            }
            var count = 0
            for v in lo...hi where v >= 2 {
                var isP = true
                var d = 2
                while d * d <= v {
                    if v % d == 0 { isP = false; break }
                    d += 1
                }
                if isP { count += 1 }
            }
            assert(primes.count == count)
        }
        print("segmented_sieve_prime_sw_d73 prop ok")
    }
}
