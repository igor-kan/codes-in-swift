@main
struct PropRunner_luhn_checksum_sw_d66 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples = ["0", "18", "1234567812345670", "4111111111111111"]
        for sample in samples {
            let completed = Luhn.appendCheckDigit(sample)
            assert(Luhn.isValid(completed))
        }
        assert(!Luhn.isValid(""))
        assert(!Luhn.isValid("12a4"))
        let base = "4111111111111111"
        assert(Luhn.isValid(base))
        var chars = Array(base)
        chars[0] = chars[0] == "4" ? "5" : "4"
        assert(!Luhn.isValid(String(chars)))
        print("luhn_checksum_sw_d66 prop ok")
    }
}
