@main
struct UnitRunner_base64_codec_sw_d67 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Base64Codec.encode("") == "")
        assert(Base64Codec.encode("f") == "Zg==")
        assert(Base64Codec.encode("fo") == "Zm8=")
        assert(Base64Codec.encode("foo") == "Zm9v")
        assert(Base64Codec.encode("foobar") == "Zm9vYmFy")
        assert(Base64Codec.decode("Zm9vYmFy") == "foobar")
        assert(Base64Codec.decode("Zg==") == "f")
        try verifyInvariant(true, "ok")
        print("base64_codec_sw_d67 unit ok")
    }
}
