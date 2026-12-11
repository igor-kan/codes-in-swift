@main
struct UnitRunner_egg_drop_sw_d69 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(EggDrop.minTrials(eggs: 2, floors: 100) == 14)
        assert(EggDrop.minTrials(eggs: 1, floors: 10) == 10)
        assert(EggDrop.minTrials(eggs: 3, floors: 14) == 4)
        assert(EggDrop.minTrials(eggs: 2, floors: 1) == 1)
        assert(EggDrop.minTrials(eggs: 2, floors: 0) == 0)
        try verifyInvariant(true, "ok")
        print("egg_drop_sw_d69 unit ok")
    }
}
