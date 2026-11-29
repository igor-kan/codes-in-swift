@main
struct UnitRunner_huffman_coding_sw_d62 {
    static func main() throws {
        try requireNonEmpty(1)
        let encoded = HuffmanCodec.encode("abracadabra")
        assert(!encoded.bits.isEmpty)
        assert(encoded.table.count == 5)
        assert(HuffmanCodec.decode(encoded.bits, table: encoded.table) == "abracadabra")
        try verifyInvariant(true, "ok")
        print("huffman_coding_sw_d62 unit ok")
    }
}
