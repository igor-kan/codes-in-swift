@main
struct UnitRunner_bitonic_sort_network_sw_d71 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(BitonicSort.sort([5, 1, 9, 3, 7, 2, 8, 4]) == [1, 2, 3, 4, 5, 7, 8, 9])
        assert(BitonicSort.sort([1, 2, 3, 4, 5]) == [1, 2, 3, 4, 5])
        assert(BitonicSort.sort([9, 8, 7, 6, 5, 4, 3]) == [3, 4, 5, 6, 7, 8, 9])
        assert(BitonicSort.sort([2, 2, 1, 1]) == [1, 1, 2, 2])
        try verifyInvariant(true, "ok")
        print("bitonic_sort_network_sw_d71 unit ok")
    }
}
