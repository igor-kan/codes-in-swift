public struct Knapsack01: Sendable, TaggedAlgorithm {
    public init() {}
    public func maxValue(capacity: Int, items: [(weight: Int, value: Int)]) -> Int {
        var dp = Array(repeating: 0, count: capacity + 1)
        for item in items where item.weight <= capacity {
            for c in stride(from: capacity, through: item.weight, by: -1) {
                dp[c] = max(dp[c], dp[c - item.weight] + item.value)
            }
        }
        return dp[capacity]
    }
}
