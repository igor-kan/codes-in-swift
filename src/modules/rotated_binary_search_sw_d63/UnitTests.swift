@main
struct UnitRunner_rotated_binary_search_sw_d63 {
    static func main() throws {
        try requireNonEmpty(1)
        let rotated = [4, 5, 6, 7, 0, 1, 2]
        assert(RotatedSearch.index(of: 0, in: rotated) == 4)
        assert(RotatedSearch.index(of: 6, in: rotated) == 2)
        assert(RotatedSearch.index(of: 3, in: rotated) == nil)
        assert(RotatedSearch.minimum(rotated) == 0)
        try verifyInvariant(true, "ok")
        print("rotated_binary_search_sw_d63 unit ok")
    }
}
