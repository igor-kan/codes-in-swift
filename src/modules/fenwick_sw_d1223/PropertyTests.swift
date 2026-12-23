@main
struct PropRunner_fenwick_sw_d1223 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        var ft = FenwickTree(count: 8)
        for i in 0..<8 { ft.add(i, delta: i + 1) }
        try verifyInvariant(ft.rangeSum(2, 5) == 18, "seq sum mismatch")
        print("fenwick_sw_d1223 prop ok")
    }
}
