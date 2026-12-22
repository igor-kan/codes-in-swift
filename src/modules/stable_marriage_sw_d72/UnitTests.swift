@main
struct UnitRunner_stable_marriage_sw_d72 {
    static func main() throws {
        try requireNonEmpty(1)
        let two = StableMarriage.match(menPrefs: [[0, 1], [1, 0]], womenPrefs: [[1, 0], [0, 1]])
        assert(two == [1, 0])
        let same = StableMarriage.match(menPrefs: [[0, 1, 2], [0, 1, 2], [0, 1, 2]], womenPrefs: [[0, 1, 2], [0, 1, 2], [0, 1, 2]])
        assert(same == [0, 1, 2])
        assert(StableMarriage.match(menPrefs: [], womenPrefs: []) == [])
        let single = StableMarriage.match(menPrefs: [[0]], womenPrefs: [[0]])
        assert(single == [0])
        try verifyInvariant(true, "ok")
        print("stable_marriage_sw_d72 unit ok")
    }
}
