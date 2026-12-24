@main
struct UnitRunner_lis_sw_d1224 {
    static func main() throws {
        try requireNonEmpty(1)
        let lf = LisFinder()
        try verifyInvariant(lf.length([10, 9, 2, 5, 3, 7, 101, 18]) == 4, "lis mismatch")
        try verifyInvariant(true, "ok")
        print("lis_sw_d1224 unit ok")
    }
}
