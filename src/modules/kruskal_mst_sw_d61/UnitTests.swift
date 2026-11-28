@main
struct UnitRunner_kruskal_mst_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        let mst = KruskalMST.totalWeight(vertices: 4, edges: [(u: 0, v: 1, w: 1), (u: 1, v: 2, w: 2), (u: 0, v: 2, w: 3), (u: 2, v: 3, w: 4)])
        assert(mst.weight == 7 && mst.used == 3)
        try verifyInvariant(true, "ok")
        print("kruskal_mst_sw_d61 unit ok")
    }
}
