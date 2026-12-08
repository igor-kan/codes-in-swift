@main
struct PropRunner_caesar_cipher_sw_d67 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples = ["", "abcxyz", "Hello, World!", "Swift 5.10"]
        for s in samples {
            for k in [0, 1, 13, 25, 27, -3] {
                let encoded = CaesarCipher.encode(s, shift: k)
                assert(CaesarCipher.decode(encoded, shift: k) == s)
            }
        }
        assert(CaesarCipher.shift("123 !?", by: 5) == "123 !?")
        assert(CaesarCipher.shift("abc", by: 26) == "abc")
        print("caesar_cipher_sw_d67 prop ok")
    }
}
