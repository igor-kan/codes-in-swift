@main
struct UnitRunner_sieve_eratosthenes_sw_d67 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(PrimeSieve.primes(upTo: 1).isEmpty)
        assert(PrimeSieve.primes(upTo: 2) == [2])
        assert(PrimeSieve.primes(upTo: 10) == [2, 3, 5, 7])
        assert(PrimeSieve.primes(upTo: 30) == [2, 3, 5, 7, 11, 13, 17, 19, 23, 29])
        assert(PrimeSieve.countPrimes(upTo: 100) == 25)
        try verifyInvariant(true, "ok")
        print("sieve_eratosthenes_sw_d67 unit ok")
    }
}
