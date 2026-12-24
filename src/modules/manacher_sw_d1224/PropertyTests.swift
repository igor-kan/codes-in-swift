@main
struct PropRunner_manacher_sw_d1224 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let mn = Manacher()
        try verifyInvariant(mn.longestLength("abacdfgdcaba") == 3, "pal fallback mismatch")
        print("manacher_sw_d1224 prop ok")
    }
}
