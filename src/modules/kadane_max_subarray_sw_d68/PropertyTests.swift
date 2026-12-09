@main
struct PropRunner_kadane_max_subarray_sw_d68 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let cases: [[Int]] = [[1, 2, 3], [-2, -3, -1], [3, -1, 4, -1, 2], [0, 0, 0], [10, -5, 10]]
        for values in cases {
            let r = Kadane.maxSubarray(values)
            assert(r.best == Kadane.maxSum(values))
            if !values.isEmpty {
                assert(r.start >= 0 && r.end < values.count && r.start <= r.end)
                assert(values[r.start...r.end].reduce(0, +) == r.best)
            }
        }
        assert(Kadane.maxSum([2, -1, 2, -1, 2]) == 4)
        print("kadane_max_subarray_sw_d68 prop ok")
    }
}
