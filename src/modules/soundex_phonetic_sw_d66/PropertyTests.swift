@main
struct PropRunner_soundex_phonetic_sw_d66 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples = ["Robert", "rupert", "Tymczak", "Pfister", "Ashcraft", "", "Washington"]
        for sample in samples {
            let code = Soundex.encode(sample)
            assert(code.count == 4)
            if !sample.isEmpty {
                assert(code.first!.isLetter)
                for ch in code.dropFirst() {
                    assert(ch.isNumber)
                }
            }
        }
        assert(Soundex.encode("robert") == Soundex.encode("ROBERT"))
        assert(Soundex.encode("Robert") == Soundex.encode("Robert"))
        print("soundex_phonetic_sw_d66 prop ok")
    }
}
