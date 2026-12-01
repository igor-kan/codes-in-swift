@main
struct UnitRunner_miller_rabin_prime_sw_d64 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(MillerRabin.isPrime(2))
        assert(MillerRabin.isPrime(97))
        assert(MillerRabin.isPrime(7919))
        assert(!MillerRabin.isPrime(1))
        assert(!MillerRabin.isPrime(100))
        try verifyInvariant(true, "ok")
        print("miller_rabin_prime_sw_d64 unit ok")
    }
}
