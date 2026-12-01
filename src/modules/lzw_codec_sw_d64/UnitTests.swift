@main
struct UnitRunner_lzw_codec_sw_d64 {
    static func main() throws {
        try requireNonEmpty(1)
        let encoded = LzwCodec.compress("TOBEORNOTTOBEORTOBEORNOT")
        assert(!encoded.isEmpty)
        assert(LzwCodec.expand(encoded) == "TOBEORNOTTOBEORTOBEORNOT")
        assert(LzwCodec.expand(LzwCodec.compress("ABABABA")) == "ABABABA")
        try verifyInvariant(true, "ok")
        print("lzw_codec_sw_d64 unit ok")
    }
}
