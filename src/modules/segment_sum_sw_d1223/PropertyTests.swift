@main
struct PropRunner_segment_sum_sw_d1223 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let st = SegSumTree([1, 2, 3, 4, 5])
        try verifyInvariant(st.querySum(0, 5) == 15, "total mismatch")
        print("segment_sum_sw_d1223 prop ok")
    }
}
