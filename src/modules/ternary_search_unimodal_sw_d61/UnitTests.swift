@main
struct UnitRunner_ternary_search_unimodal_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        let peak = TernarySearch.maximumIndex([-1.0, 3.0, 5.0, 4.0, 2.0])
        assert(peak == 2)
        assert(TernarySearch.maximumValue([-1.0, 3.0, 5.0, 4.0, 2.0]) == 5.0)
        try verifyInvariant(true, "ok")
        print("ternary_search_unimodal_sw_d61 unit ok")
    }
}
