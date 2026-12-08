@main
struct PropRunner_verhoeff_checksum_sw_d66 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples = ["0", "236", "12345", "75872", "123456789012"]
        for sample in samples {
            let completed = Verhoeff.appendCheckDigit(sample)
            assert(Verhoeff.isValid(completed))
            let digit = Verhoeff.checkDigit(sample)
            assert(digit >= 0 && digit <= 9)
        }
        assert(Verhoeff.isValid("1428570"))
        assert(!Verhoeff.isValid("1428571"))
        assert(!Verhoeff.isValid(""))
        print("verhoeff_checksum_sw_d66 prop ok")
    }
}
