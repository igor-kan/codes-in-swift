@main
struct UnitRunner_quickselect_kth_sw_d68 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Quickselect.kthSmallest([3, 1, 2, 5, 4], 1) == 1)
        assert(Quickselect.kthSmallest([3, 1, 2, 5, 4], 3) == 3)
        assert(Quickselect.kthSmallest([3, 1, 2, 5, 4], 5) == 5)
        assert(Quickselect.kthSmallest([7], 1) == 7)
        assert(Quickselect.kthSmallest([1, 2, 3], 0) == nil)
        assert(Quickselect.kthSmallest([1, 2, 3], 4) == nil)
        try verifyInvariant(true, "ok")
        print("quickselect_kth_sw_d68 unit ok")
    }
}
