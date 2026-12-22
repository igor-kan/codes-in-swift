public enum PollardPMinus1 {
    public static func factor(_ n: UInt64, bound: Int = 64) -> UInt64? {
        if n <= 1 { return nil }
        if n % 2 == 0 { return 2 }
        let limit = max(bound, 2)
        var a: UInt64 = 2 % n
        for j in 2...limit {
            a = modPow(a, UInt64(j), n)
            let diff: UInt64 = a == 0 ? n : a - 1
            let g = gcd(diff, n)
            if g > 1 && g < n { return g }
            if g == n { return nil }
        }
        return nil
    }

    private static func modPow(_ base: UInt64, _ exp: UInt64, _ mod: UInt64) -> UInt64 {
        var result: UInt64 = 1 % mod
        var b = base % mod
        var e = exp
        while e > 0 {
            if e & 1 == 1 {
                result = (result &* b) % mod
            }
            b = (b &* b) % mod
            e >>= 1
        }
        return result
    }

    private static func gcd(_ a: UInt64, _ b: UInt64) -> UInt64 {
        var x = a
        var y = b
        while y != 0 {
            let t = x % y
            x = y
            y = t
        }
        return x
    }
}
