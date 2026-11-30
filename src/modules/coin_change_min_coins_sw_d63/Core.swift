public enum CoinChange {
    public static func minimumCoins(coins: [Int], amount: Int) -> Int {
        guard amount >= 0 else { return -1 }
        let inf = Int.max / 4
        var dp = Array(repeating: inf, count: amount + 1)
        dp[0] = 0
        for coin in coins where coin > 0 {
            if coin > amount { continue }
            for value in coin...amount {
                if dp[value - coin] + 1 < dp[value] {
                    dp[value] = dp[value - coin] + 1
                }
            }
        }
        return dp[amount] >= inf ? -1 : dp[amount]
    }

    public static func ways(coins: [Int], amount: Int) -> Int {
        guard amount >= 0 else { return 0 }
        var dp = Array(repeating: 0, count: amount + 1)
        dp[0] = 1
        for coin in coins where coin > 0 {
            if coin > amount { continue }
            for value in coin...amount {
                dp[value] += dp[value - coin]
            }
        }
        return dp[amount]
    }
}
