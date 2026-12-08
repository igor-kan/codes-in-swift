@main
struct UnitRunner_verhoeff_checksum_sw_d66 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Verhoeff.checkDigit("236") == 3)
        assert(Verhoeff.appendCheckDigit("236") == "2363")
        assert(Verhoeff.isValid("2363"))
        assert(!Verhoeff.isValid("2364"))
        assert(Verhoeff.isValid(Verhoeff.appendCheckDigit("12345")))
        try verifyInvariant(true, "ok")
        print("verhoeff_checksum_sw_d66 unit ok")
    }
}
