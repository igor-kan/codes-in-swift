@main
struct PropRunner_knapsack_01_dp_sw_d63 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let empty = Knapsack.solve(weights: [], values: [], capacity: 10)
        assert(empty.bestValue == 0 && empty.chosen.isEmpty)
        let tooHeavy = Knapsack.solve(weights: [11], values: [100], capacity: 10)
        assert(tooHeavy.bestValue == 0)
        let zeroCap = Knapsack.solve(weights: [1, 2], values: [3, 4], capacity: 0)
        assert(zeroCap.bestValue == 0)
        let mismatch = Knapsack.solve(weights: [1], values: [1, 2], capacity: 3)
        assert(mismatch.bestValue == 0)
        print("knapsack_01_dp_sw_d63 prop ok")
    }
}
