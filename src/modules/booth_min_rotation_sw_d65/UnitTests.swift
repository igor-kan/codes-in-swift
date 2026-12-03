@main
struct UnitRunner_booth_min_rotation_sw_d65 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(BoothRotation.leastRotation("baba") == "abab")
        assert(BoothRotation.leastRotation("cba") == "acb")
        assert(BoothRotation.leastRotation("aaaa") == "aaaa")
        assert(BoothRotation.leastRotation("bcab") == "abbc")
        assert(BoothRotation.leastRotationIndex("aaaa") == 0)
        try verifyInvariant(true, "ok")
        print("booth_min_rotation_sw_d65 unit ok")
    }
}
