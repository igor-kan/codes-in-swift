@main
struct UnitRunner_coin_change_min_coins_sw_d63 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(CoinChange.minimumCoins(coins: [1, 2, 5], amount: 11) == 3)
        assert(CoinChange.minimumCoins(coins: [2], amount: 3) == -1)
        assert(CoinChange.ways(coins: [1, 2, 5], amount: 5) == 4)
        try verifyInvariant(true, "ok")
        print("coin_change_min_coins_sw_d63 unit ok")
    }
}
