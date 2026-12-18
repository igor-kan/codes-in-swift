public enum KaratsubaMultiply {
    public static func multiply(_ a: UInt64, _ b: UInt64) -> UInt64 {
        return rec(a, b, bits: 64)
    }

    private static func rec(_ a: UInt64, _ b: UInt64, bits: Int) -> UInt64 {
        if a == 0 || b == 0 { return 0 }
        if bits <= 16 { return a &* b }
        let half = bits / 2
        let mask: UInt64 = (UInt64(1) << UInt64(half)) - 1
        let a0 = a & mask
        let a1 = a >> UInt64(half)
        let b0 = b & mask
        let b1 = b >> UInt64(half)
        let z0 = rec(a0, b0, bits: half)
        let z2 = rec(a1, b1, bits: half)
        let z1 = rec(a0 &+ a1, b0 &+ b1, bits: half)
        let cross = z1 &- z0 &- z2
        return z0 &+ (cross << UInt64(half)) &+ (z2 << UInt64(2 * half))
    }
}
