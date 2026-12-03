@main
struct PropRunner_booth_min_rotation_sw_d65 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples = ["abab", "banana", "cba", "aab", "racecar", "bbaacca"]
        for s in samples {
            assert(BoothRotation.leastRotation(s) == BoothRotation.naiveLeastRotation(s))
        }
        assert(BoothRotation.leastRotation("") == "")
        assert(BoothRotation.leastRotation("x") == "x")
        assert(BoothRotation.leastRotation("zyx") == "xyz")
        print("booth_min_rotation_sw_d65 prop ok")
    }
}
