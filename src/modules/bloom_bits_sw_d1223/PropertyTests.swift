@main
struct PropRunner_bloom_bits_sw_d1223 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        var bf = CompactBloom(wordCount: 16, hashes: 5)
        for v in UInt64(1)...40 { bf.insert(v * 7) }
        for v in UInt64(1)...40 { try verifyInvariant(bf.mayContain(v * 7), "bloom check failed") }
        print("bloom_bits_sw_d1223 prop ok")
    }
}
