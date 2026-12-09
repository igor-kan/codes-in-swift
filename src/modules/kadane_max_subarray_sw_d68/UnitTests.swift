@main
struct UnitRunner_kadane_max_subarray_sw_d68 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(Kadane.maxSum([-2, 1, -3, 4, -1, 2, 1, -5, 4]) == 6)
        assert(Kadane.maxSum([-1, -2, -3]) == -1)
        let r = Kadane.maxSubarray([1, 2, 3, -10, 4])
        assert(r.best == 6 && r.start == 0 && r.end == 2)
        assert(Kadane.maxSum([5]) == 5)
        assert(Kadane.maxSubarray([]).best == 0)
        try verifyInvariant(true, "ok")
        print("kadane_max_subarray_sw_d68 unit ok")
    }
}
