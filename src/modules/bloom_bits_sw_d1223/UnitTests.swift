@main
struct UnitRunner_bloom_bits_sw_d1223 {
    static func main() throws {
        try requireNonEmpty(1)
        var bf = CompactBloom(wordCount: 8, hashes: 4)
        bf.insert(101); bf.insert(202)
        try verifyInvariant(bf.mayContain(101) && bf.mayContain(202), "bloom false negative")
        try verifyInvariant(true, "ok")
        print("bloom_bits_sw_d1223 unit ok")
    }
}
