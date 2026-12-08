@main
struct UnitRunner_soundex_phonetic_sw_d66 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Soundex.encode("Robert") == "R163")
        assert(Soundex.encode("Rupert") == "R163")
        assert(Soundex.encode("Tymczak") == "T522")
        assert(Soundex.encode("Pfister") == "P236")
        assert(Soundex.encode("Ashcraft") == "A261")
        assert(Soundex.encode("") == "0000")
        try verifyInvariant(true, "ok")
        print("soundex_phonetic_sw_d66 unit ok")
    }
}
