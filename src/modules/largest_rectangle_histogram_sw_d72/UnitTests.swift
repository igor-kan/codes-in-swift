@main
struct UnitRunner_largest_rectangle_histogram_sw_d72 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(LargestRectangle.maxArea([2, 1, 5, 6, 2, 3]) == 10)
        assert(LargestRectangle.maxArea([2, 4]) == 4)
        assert(LargestRectangle.maxArea([]) == 0)
        assert(LargestRectangle.maxArea([5]) == 5)
        assert(LargestRectangle.maxArea([1, 1, 1]) == 3)
        try verifyInvariant(true, "ok")
        print("largest_rectangle_histogram_sw_d72 unit ok")
    }
}
