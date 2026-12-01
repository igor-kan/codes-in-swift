@main
struct PropRunner_lis_tails_sw_d64 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(LongestIncreasing.solve([]).length == 0)
        assert(LongestIncreasing.solve([5]).sequence == [5])
        assert(LongestIncreasing.solve([5, 4, 3, 2, 1]).length == 1)
        assert(LongestIncreasing.solve([1, 2, 3, 4]).length == 4)
        let dup = LongestIncreasing.solve([2, 2, 2, 2])
        assert(dup.length == 1 && dup.sequence == [2])
        print("lis_tails_sw_d64 prop ok")
    }
}
