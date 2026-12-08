@main
struct UnitRunner_game_of_life_step_sw_d67 {
    static func main() throws {
        try requireNonEmpty(1)
        let block = [[true, true], [true, true]]
        assert(GameOfLife.step(block) == block)
        let blinker = [
            [false, false, false],
            [true, true, true],
            [false, false, false]
        ]
        let after = GameOfLife.step(blinker)
        assert(GameOfLife.population(after) == 3)
        assert(GameOfLife.population(GameOfLife.step(after)) == 3)
        assert(GameOfLife.population(GameOfLife.step(GameOfLife.step(after))) == 3)
        try verifyInvariant(true, "ok")
        print("game_of_life_step_sw_d67 unit ok")
    }
}
