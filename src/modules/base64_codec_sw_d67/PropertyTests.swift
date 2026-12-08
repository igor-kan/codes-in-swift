@main
struct PropRunner_base64_codec_sw_d67 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples = ["", "a", "ab", "abc", "hello", "swift", "base64 codec"]
        for s in samples {
            let encoded = Base64Codec.encode(s)
            assert(Base64Codec.decode(encoded) == s)
        }
        assert(Base64Codec.decode("!!!!") == nil)
        assert(Base64Codec.encode("").isEmpty)
        print("base64_codec_sw_d67 prop ok")
    }
}
