@main
struct PropRunner_lzw_codec_sw_d64 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(LzwCodec.compress("").isEmpty)
        assert(LzwCodec.expand([]) == "")
        assert(LzwCodec.expand(LzwCodec.compress("A")) == "A")
        let chars = Array("abcde")
        let longText = (0..<50).map { String(chars[$0 % 5]) }.joined()
        assert(LzwCodec.expand(LzwCodec.compress(longText)) == longText)
        print("lzw_codec_sw_d64 prop ok")
    }
}
