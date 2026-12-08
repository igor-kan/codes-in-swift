@main
struct UnitRunner_caesar_cipher_sw_d67 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(CaesarCipher.shift("abc", by: 1) == "bcd")
        assert(CaesarCipher.shift("xyz", by: 3) == "abc")
        assert(CaesarCipher.shift("Hello, World!", by: 0) == "Hello, World!")
        assert(CaesarCipher.decode(CaesarCipher.encode("attack at dawn", shift: 7), shift: 7) == "attack at dawn")
        try verifyInvariant(true, "ok")
        print("caesar_cipher_sw_d67 unit ok")
    }
}
