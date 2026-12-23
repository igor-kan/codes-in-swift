@main
struct UnitRunner_segment_sum_sw_d1223 {
    static func main() throws {
        try requireNonEmpty(1)
        var st = SegSumTree([2, 4, 6, 8])
        try verifyInvariant(st.querySum(1, 3) == 10, "sum mismatch")
        st.set(2, 10)
        try verifyInvariant(st.querySum(0, 4) == 24, "update sum mismatch")
        try verifyInvariant(true, "ok")
        print("segment_sum_sw_d1223 unit ok")
    }
}
