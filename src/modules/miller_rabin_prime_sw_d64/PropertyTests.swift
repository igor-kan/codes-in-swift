@main
struct PropRunner_miller_rabin_prime_sw_d64 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(!MillerRabin.isPrime(-7))
        assert(!MillerRabin.isPrime(9))
        assert(MillerRabin.isPrime(104729))
        assert(!MillerRabin.isPrime(104730))
        let primes: [Int64] = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]
        for p in primes {
            assert(MillerRabin.isPrime(p))
        }
        print("miller_rabin_prime_sw_d64 prop ok")
    }
}
