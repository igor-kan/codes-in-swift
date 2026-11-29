@main
struct PropRunner_quickselect_kth_sw_d62 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        var data: [Int] = []
        var state: UInt64 = 123456789
        for _ in 0..<200 {
            state = state &* 6364136223846793005 &+ 1442695040888963407
            data.append(Int(state % 1000))
        }
        let sorted = data.sorted()
        for k in [0, 7, 99, 199] {
            assert(QuickSelect.kthSmallest(data, k) == sorted[k])
        }
        assert(QuickSelect.kthSmallest(data, -1) == nil)
        assert(QuickSelect.kthSmallest(data, 200) == nil)
        assert(QuickSelect.kthSmallest([42], 0) == 42)
        print("quickselect_kth_sw_d62 prop ok")
    }
}
