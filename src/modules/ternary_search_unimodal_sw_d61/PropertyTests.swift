@main
struct PropRunner_ternary_search_unimodal_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(TernarySearch.maximumIndex([9.0, 7.0, 5.0, 1.0]) == 0)
        assert(TernarySearch.maximumValue([1.0, 2.0, 2.0, 2.0, 1.0]) == 2.0)
        assert(TernarySearch.maximumIndex([42.0]) == 0)
        assert(TernarySearch.maximumIndex([]) == -1)
        print("ternary_search_unimodal_sw_d61 prop ok")
    }
}
