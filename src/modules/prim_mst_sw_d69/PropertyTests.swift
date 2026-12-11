@main
struct PropRunner_prim_mst_sw_d69 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let split = [(0, 1, 1), (2, 3, 2)]
        assert(PrimMst.totalWeight(4, split) == 3)
        let triangle = [(0, 1, 4), (1, 2, 1), (0, 2, 3)]
        assert(PrimMst.totalWeight(3, triangle) == 4)
        for n in 1...6 {
            assert(PrimMst.totalWeight(n, []) == 0)
        }
        let duplicate = [(0, 1, 5), (0, 1, 2), (1, 2, 3)]
        assert(PrimMst.totalWeight(3, duplicate) == 5)
        print("prim_mst_sw_d69 prop ok")
    }
}
