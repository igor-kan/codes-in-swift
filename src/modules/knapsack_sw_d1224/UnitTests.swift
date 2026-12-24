@main
struct UnitRunner_knapsack_sw_d1224 {
    static func main() throws {
        try requireNonEmpty(1)
        let ks = Knapsack01()
        try verifyInvariant(ks.maxValue(capacity: 5, items: [(1, 10), (2, 15), (3, 40), (4, 50)]) == 60, "knap mismatch")
        try verifyInvariant(true, "ok")
        print("knapsack_sw_d1224 unit ok")
    }
}
