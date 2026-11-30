@main
struct PropRunner_rotated_binary_search_sw_d63 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(RotatedSearch.index(of: 5, in: [5]) == 0)
        assert(RotatedSearch.minimum([5]) == 5)
        assert(RotatedSearch.minimum([]) == nil)
        let sorted = [1, 2, 3, 4, 5]
        assert(RotatedSearch.index(of: 4, in: sorted) == 3)
        assert(RotatedSearch.index(of: 9, in: sorted) == nil)
        assert(RotatedSearch.minimum([3, 1, 2]) == 1)
        print("rotated_binary_search_sw_d63 prop ok")
    }
}
