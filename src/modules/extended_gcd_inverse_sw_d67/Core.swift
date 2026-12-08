public struct ExtendedGCDResult: Sendable, Equatable {
    public let gcd: Int
    public let x: Int
    public let y: Int
    public init(gcd: Int, x: Int, y: Int) {
        self.gcd = gcd
        self.x = x
        self.y = y
    }
}

public enum ExtendedGCD {
    public static func compute(_ a: Int, _ b: Int) -> ExtendedGCDResult {
        var oldR = a, r = b
        var oldS = 1, s = 0
        var oldT = 0, t = 1
        while r != 0 {
            let q = oldR / r
            (oldR, r) = (r, oldR - q * r)
            (oldS, s) = (s, oldS - q * s)
            (oldT, t) = (t, oldT - q * t)
        }
        return ExtendedGCDResult(gcd: oldR, x: oldS, y: oldT)
    }

    public static func inverse(_ a: Int, modulus m: Int) -> Int? {
        guard m > 0 else { return nil }
        let result = compute(a, m)
        if result.gcd != 1 { return nil }
        return ((result.x % m) + m) % m
    }
}
