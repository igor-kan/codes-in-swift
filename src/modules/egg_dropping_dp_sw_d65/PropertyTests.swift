@main
struct PropRunner_egg_dropping_dp_sw_d65 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(EggDrop.minTrials(eggs: 2, floors: 100) == 14)
        assert(EggDrop.minTrials(eggs: 1, floors: 7) == 7)
        assert(EggDrop.minTrials(eggs: 5, floors: 0) == 0)
        var previous = 0
        for floors in 1...30 {
            let value = EggDrop.minTrials(eggs: 3, floors: floors)
            assert(value >= previous)
            previous = value
        }
        print("egg_dropping_dp_sw_d65 prop ok")
    }
}
