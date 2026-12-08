@main
struct PropRunner_sieve_eratosthenes_sw_d67 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let primes = PrimeSieve.primes(upTo: 100)
        for p in primes {
            assert(p >= 2)
            if p > 2 {
                for d in 2..<p where d * d <= p {
                    assert(p % d != 0)
                }
            }
        }
        assert(PrimeSieve.countPrimes(upTo: 0) == 0)
        assert(PrimeSieve.countPrimes(upTo: 1000) == 168)
        print("sieve_eratosthenes_sw_d67 prop ok")
    }
}
