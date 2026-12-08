@main
struct PropRunner_game_of_life_step_sw_d67 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let empty: [[Bool]] = []
        assert(GameOfLife.step(empty).isEmpty)
        let single = [[true]]
        assert(GameOfLife.population(GameOfLife.step(single)) == 0)
        let block = [[true, true], [true, true]]
        let once = GameOfLife.step(block)
        assert(once == block)
        assert(GameOfLife.population(once) == 4)
        assert(GameOfLife.population(GameOfLife.step(GameOfLife.step(block))) == 4)
        print("game_of_life_step_sw_d67 prop ok")
    }
}
