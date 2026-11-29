@main
struct UnitRunner_quickselect_kth_sw_d62 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(QuickSelect.kthSmallest([7, 1, 5, 3, 9, 2], 0) == 1)
        assert(QuickSelect.kthSmallest([7, 1, 5, 3, 9, 2], 5) == 9)
        assert(QuickSelect.kthSmallest([7, 1, 5, 3, 9, 2], 2) == 3)
        assert(QuickSelect.kthSmallest([], 0) == nil)
        try verifyInvariant(true, "ok")
        print("quickselect_kth_sw_d62 unit ok")
    }
}
