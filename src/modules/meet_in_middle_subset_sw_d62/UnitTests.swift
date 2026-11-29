@main
struct UnitRunner_meet_in_middle_subset_sw_d62 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(MeetInMiddle.hasSubsetSum([3, 34, 4, 12, 5, 2], target: 9))
        assert(!MeetInMiddle.hasSubsetSum([3, 34, 4, 12, 5, 2], target: 30))
        assert(MeetInMiddle.countSubsets([2, 3, 5], target: 5) == 2)
        try verifyInvariant(true, "ok")
        print("meet_in_middle_subset_sw_d62 unit ok")
    }
}
