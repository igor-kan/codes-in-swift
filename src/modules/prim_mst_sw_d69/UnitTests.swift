@main
struct UnitRunner_prim_mst_sw_d69 {
    static func main() throws {
        try requireNonEmpty(1)
        let edges = [(0, 1, 2), (0, 3, 6), (1, 2, 3), (1, 3, 8), (1, 4, 5), (2, 4, 7), (3, 4, 9)]
        assert(PrimMst.totalWeight(5, edges) == 16)
        assert(PrimMst.totalWeight(0, []) == 0)
        assert(PrimMst.totalWeight(3, []) == 0)
        try verifyInvariant(true, "ok")
        print("prim_mst_sw_d69 unit ok")
    }
}
