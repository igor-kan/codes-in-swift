@main
struct UnitRunner_manacher_sw_d1224 {
    static func main() throws {
        try requireNonEmpty(1)
        let mn = Manacher()
        try verifyInvariant(mn.longestLength("racecar") == 7 && mn.longestLength("cbbd") == 2, "pal length mismatch")
        try verifyInvariant(true, "ok")
        print("manacher_sw_d1224 unit ok")
    }
}
