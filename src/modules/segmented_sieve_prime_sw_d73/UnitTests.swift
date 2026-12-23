@main
struct UnitRunner_segmented_sieve_prime_sw_d73 {
    static func main() throws {
        try requireNonEmpty(1)
        let small = SegmentedSieve.primes(low: 0, high: 30)
        assert(small == [2, 3, 5, 7, 11, 13, 17, 19, 23, 29])
        assert(SegmentedSieve.primes(low: 14, high: 16).isEmpty)
        assert(SegmentedSieve.primes(low: 17, high: 17) == [17])
        assert(SegmentedSieve.primes(low: 1, high: 1).isEmpty)
        try verifyInvariant(true, "ok")
        print("segmented_sieve_prime_sw_d73 unit ok")
    }
}
