@main
struct PropRunner_z_algo_sw_d1224 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let zm = ZMatcher()
        try verifyInvariant(zm.findAll(text: "aaaaaa", pattern: "aa").count == 5, "overlap mismatch")
        print("z_algo_sw_d1224 prop ok")
    }
}
