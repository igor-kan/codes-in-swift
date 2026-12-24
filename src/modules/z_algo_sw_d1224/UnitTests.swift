@main
struct UnitRunner_z_algo_sw_d1224 {
    static func main() throws {
        try requireNonEmpty(1)
        let zm = ZMatcher()
        try verifyInvariant(zm.findAll(text: "ababcababa", pattern: "aba") == [0, 5, 7], "z hits mismatch")
        try verifyInvariant(true, "ok")
        print("z_algo_sw_d1224 unit ok")
    }
}
