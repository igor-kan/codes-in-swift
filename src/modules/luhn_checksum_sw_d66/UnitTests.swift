@main
struct UnitRunner_luhn_checksum_sw_d66 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Luhn.isValid("79927398713"))
        assert(!Luhn.isValid("79927398710"))
        assert(Luhn.checkDigit("7992739871") == 3)
        let full = Luhn.appendCheckDigit("7992739871")
        assert(full == "79927398713")
        assert(Luhn.isValid(full))
        try verifyInvariant(true, "ok")
        print("luhn_checksum_sw_d66 unit ok")
    }
}
