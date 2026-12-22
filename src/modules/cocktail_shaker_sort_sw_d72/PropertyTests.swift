@main
struct PropRunner_cocktail_shaker_sort_sw_d72 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let samples: [[Int]] = [[], [7], [2, 2, 1, 1], [0, -4, 9, 3, -4, 15, 6]]
        for s in samples {
            let sorted = CocktailShakerSort.sort(s)
            assert(sorted == s.sorted())
            assert(CocktailShakerSort.sort(sorted) == sorted)
        }
        let wide = [100, -50, 17, 17, 3, 88, 42, -1, 0, 64]
        assert(CocktailShakerSort.sort(wide) == wide.sorted())
        print("cocktail_shaker_sort_sw_d72 prop ok")
    }
}
