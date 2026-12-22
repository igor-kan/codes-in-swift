@main
struct PropRunner_largest_rectangle_histogram_sw_d72 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let cases: [[Int]] = [[2, 1, 5, 6, 2, 3], [4, 2, 0, 3, 2, 5], [1, 3, 2, 3, 1], [6, 5, 4, 3, 2]]
        for heights in cases {
            var brute = 0
            for l in 0..<heights.count {
                var minH = Int.max
                for r in l..<heights.count {
                    minH = min(minH, heights[r])
                    brute = max(brute, minH * (r - l + 1))
                }
            }
            assert(LargestRectangle.maxArea(heights) == brute)
        }
        assert(LargestRectangle.maxArea([0, 0, 0]) == 0)
        print("largest_rectangle_histogram_sw_d72 prop ok")
    }
}
