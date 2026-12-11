@main
struct PropRunner_egg_drop_sw_d69 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        for eggs in 1...4 {
            var previous = 0
            for floors in 0...30 {
                let trials = EggDrop.minTrials(eggs: eggs, floors: floors)
                assert(trials <= floors)
                assert(trials >= previous)
                previous = trials
            }
        }
        assert(EggDrop.minTrials(eggs: 10, floors: 6) == 3)
        assert(EggDrop.minTrials(eggs: 1, floors: 25) == 25)
        print("egg_drop_sw_d69 prop ok")
    }
}
