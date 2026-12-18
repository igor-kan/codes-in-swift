@main
struct UnitRunner_karatsuba_bigint_sw_d71 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(KaratsubaMultiply.multiply(123456789, 987654321) == 121932631112635269)
        assert(KaratsubaMultiply.multiply(0, 12345) == 0)
        assert(KaratsubaMultiply.multiply(1, 67890) == 67890)
        assert(KaratsubaMultiply.multiply(123, 456) == 56088)
        assert(KaratsubaMultiply.multiply(9999, 9999) == 99980001)
        try verifyInvariant(true, "ok")
        print("karatsuba_bigint_sw_d71 unit ok")
    }
}
