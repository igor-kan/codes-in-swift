@main
struct PropRunner_meet_in_middle_subset_sw_d62 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(MeetInMiddle.hasSubsetSum([], target: 0))
        assert(!MeetInMiddle.hasSubsetSum([1, 2, 4], target: 8))
        assert(MeetInMiddle.countSubsets([1, 1, 1], target: 2) == 3)
        assert(MeetInMiddle.countSubsets([], target: 0) == 1)
        let values = [2, 4, 6]
        var total = 0
        for t in -1...13 {
            total += MeetInMiddle.countSubsets(values, target: t)
        }
        assert(total == 8)
        print("meet_in_middle_subset_sw_d62 prop ok")
    }
}
