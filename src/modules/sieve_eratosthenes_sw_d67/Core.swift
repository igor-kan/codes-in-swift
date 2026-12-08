public enum PrimeSieve {
    public static func primes(upTo limit: Int) -> [Int] {
        guard limit >= 2 else { return [] }
        var sieve = [Bool](repeating: true, count: limit + 1)
        sieve[0] = false
        sieve[1] = false
        var p = 2
        while p * p <= limit {
            if sieve[p] {
                var multiple = p * p
                while multiple <= limit {
                    sieve[multiple] = false
                    multiple += p
                }
            }
            p += 1
        }
        var result = [Int]()
        for i in 2...limit where sieve[i] {
            result.append(i)
        }
        return result
    }

    public static func countPrimes(upTo limit: Int) -> Int {
        return primes(upTo: limit).count
    }
}
