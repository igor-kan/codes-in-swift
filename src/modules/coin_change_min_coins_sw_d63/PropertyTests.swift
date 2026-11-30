@main
struct PropRunner_coin_change_min_coins_sw_d63 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(CoinChange.minimumCoins(coins: [], amount: 0) == 0)
        assert(CoinChange.minimumCoins(coins: [5], amount: 0) == 0)
        assert(CoinChange.minimumCoins(coins: [3, 7], amount: 5) == -1)
        assert(CoinChange.ways(coins: [2], amount: 3) == 0)
        assert(CoinChange.ways(coins: [], amount: 0) == 1)
        assert(CoinChange.minimumCoins(coins: [1], amount: -5) == -1)
        print("coin_change_min_coins_sw_d63 prop ok")
    }
}
