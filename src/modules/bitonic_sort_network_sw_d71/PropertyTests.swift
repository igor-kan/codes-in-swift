@main
struct PropRunner_bitonic_sort_network_sw_d71 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples: [[Int]] = [[], [42], [10, -3, 7, 7, 0, 2], [4, 4, 4, 4], [6, 5, 4, 3, 2, 1]]
        for s in samples {
            assert(BitonicSort.sort(s) == s.sorted())
        }
        let wide = [100, -50, 17, 17, 3, 88, 42, -1, 0, 64]
        assert(BitonicSort.sort(wide) == wide.sorted())
        print("bitonic_sort_network_sw_d71 prop ok")
    }
}
