@main
struct PropRunner_lis_sw_d1224 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let lf = LisFinder()
        try verifyInvariant(lf.length([5, 4, 3, 2, 1]) == 1 && lf.length([1, 2, 3, 4]) == 4, "lis bounds mismatch")
        print("lis_sw_d1224 prop ok")
    }
}
