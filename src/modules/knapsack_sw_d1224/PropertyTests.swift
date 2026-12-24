@main
struct PropRunner_knapsack_sw_d1224 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let ks = Knapsack01()
        try verifyInvariant(ks.maxValue(capacity: 0, items: [(1, 10), (2, 20)]) == 0, "zero cap mismatch")
        print("knapsack_sw_d1224 prop ok")
    }
}
