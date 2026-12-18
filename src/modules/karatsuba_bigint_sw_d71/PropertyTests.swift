@main
struct PropRunner_karatsuba_bigint_sw_d71 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let pairs: [(UInt64, UInt64)] = [(12, 34), (255, 257), (1024, 4096), (98765, 4321)]
        for (a, b) in pairs {
            assert(KaratsubaMultiply.multiply(a, b) == a * b)
            assert(KaratsubaMultiply.multiply(a, b) == KaratsubaMultiply.multiply(b, a))
        }
        let a: UInt64 = 12345, b: UInt64 = 6789, c: UInt64 = 987
        assert(KaratsubaMultiply.multiply(a, b &+ c) == KaratsubaMultiply.multiply(a, b) &+ KaratsubaMultiply.multiply(a, c))
        print("karatsuba_bigint_sw_d71 prop ok")
    }
}
