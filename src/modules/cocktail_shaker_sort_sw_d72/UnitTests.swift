@main
struct UnitRunner_cocktail_shaker_sort_sw_d72 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(CocktailShakerSort.sort([3, 1, 4, 1, 5, 9, 2, 6]) == [1, 1, 2, 3, 4, 5, 6, 9])
        assert(CocktailShakerSort.sort([]) == [])
        assert(CocktailShakerSort.sort([42]) == [42])
        assert(CocktailShakerSort.sort([1, 2, 3, 4]) == [1, 2, 3, 4])
        assert(CocktailShakerSort.sort([9, 8, 7, 6, 5]) == [5, 6, 7, 8, 9])
        try verifyInvariant(true, "ok")
        print("cocktail_shaker_sort_sw_d72 unit ok")
    }
}
