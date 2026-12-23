@main
struct UnitRunner_fenwick_sw_d1223 {
    static func main() throws {
        try requireNonEmpty(1)
        var ft = FenwickTree(count: 6)
        ft.add(1, delta: 5); ft.add(3, delta: 7); ft.add(5, delta: 2)
        try verifyInvariant(ft.rangeSum(1, 3) == 12 && ft.rangeSum(0, 5) == 14, "range sum mismatch")
        try verifyInvariant(true, "ok")
        print("fenwick_sw_d1223 unit ok")
    }
}
