@main
struct PropRunner_quickselect_kth_sw_d68 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples: [[Int]] = [[9, 4, 7, 1, 8, 2, 6, 3, 5], [5, 5, 5], [-3, -1, -2], [10]]
        for values in samples {
            let sorted = values.sorted()
            for k in 1...values.count {
                assert(Quickselect.kthSmallest(values, k) == sorted[k - 1])
            }
        }
        assert(Quickselect.kthSmallest([], 1) == nil)
        assert(Quickselect.median([4, 1, 3, 2]) == 2)
        print("quickselect_kth_sw_d68 prop ok")
    }
}
