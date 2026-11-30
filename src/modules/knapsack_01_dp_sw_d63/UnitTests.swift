@main
struct UnitRunner_knapsack_01_dp_sw_d63 {
    static func main() throws {
        try requireNonEmpty(1)
        let result = Knapsack.solve(weights: [1, 3, 4, 5], values: [1, 4, 5, 7], capacity: 7)
        assert(result.bestValue == 9)
        assert(result.chosen.count == 2)
        let chosenValue = result.chosen.reduce(0) { $0 + [1, 4, 5, 7][$1] }
        assert(chosenValue == 9)
        try verifyInvariant(true, "ok")
        print("knapsack_01_dp_sw_d63 unit ok")
    }
}
