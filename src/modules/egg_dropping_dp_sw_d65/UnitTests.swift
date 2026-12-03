@main
struct UnitRunner_egg_dropping_dp_sw_d65 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(EggDrop.minTrials(eggs: 2, floors: 10) == 4)
        assert(EggDrop.minTrials(eggs: 1, floors: 10) == 10)
        assert(EggDrop.minTrials(eggs: 3, floors: 14) == 4)
        assert(EggDrop.minTrials(eggs: 2, floors: 1) == 1)
        try verifyInvariant(true, "ok")
        print("egg_dropping_dp_sw_d65 unit ok")
    }
}
