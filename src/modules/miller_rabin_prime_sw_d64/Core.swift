public enum MillerRabin {
    private static let witnesses: [UInt64] = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]

    private static func multiplyMod(_ a: UInt64, _ b: UInt64, _ mod: UInt64) -> UInt64 {
        return (a &* b) % mod
    }

    private static func powerMod(_ base: UInt64, _ exponent: UInt64, _ mod: UInt64) -> UInt64 {
        var result: UInt64 = 1 % mod
        var b = base % mod
        var e = exponent
        while e > 0 {
            if e & 1 == 1 {
                result = multiplyMod(result, b, mod)
            }
            b = multiplyMod(b, b, mod)
            e >>= 1
        }
        return result
    }

    public static func isPrime(_ value: Int64) -> Bool {
        if value < 2 { return false }
        let n = UInt64(value)
        for p in witnesses where n % p == 0 {
            return n == p
        }
        var d = n - 1
        var s = 0
        while d & 1 == 0 {
            d >>= 1
            s += 1
        }
        for a in witnesses {
            if a >= n { continue }
            var x = powerMod(a, d, n)
            if x == 1 || x == n - 1 { continue }
            var composite = true
            for _ in 1..<s {
                x = multiplyMod(x, x, n)
                if x == n - 1 {
                    composite = false
                    break
                }
            }
            if composite { return false }
        }
        return true
    }
}
