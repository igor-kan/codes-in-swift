@main
struct PropRunner_huffman_coding_sw_d62 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let text = "mississippi river"
        let roundTrip = HuffmanCodec.encode(text)
        assert(HuffmanCodec.decode(roundTrip.bits, table: roundTrip.table) == text)
        let single = HuffmanCodec.encode("zzzz")
        assert(single.bits == "0000")
        assert(HuffmanCodec.decode(single.bits, table: single.table) == "zzzz")
        assert(HuffmanCodec.encode("").bits.isEmpty)
        let codes = HuffmanCodec.codeTable("aabb")
        for a in codes {
            for b in codes where a.symbol != b.symbol {
                assert(!a.code.hasPrefix(b.code) && !b.code.hasPrefix(a.code))
            }
        }
        print("huffman_coding_sw_d62 prop ok")
    }
}
