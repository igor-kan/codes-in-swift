@main
struct PropRunner_kruskal_mst_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let forest = KruskalMST.totalWeight(vertices: 5, edges: [(u: 0, v: 1, w: 2), (u: 3, v: 4, w: 5)])
        assert(forest.weight == 7 && forest.used == 2)
        let triangle = KruskalMST.totalWeight(vertices: 3, edges: [(u: 0, v: 1, w: 5), (u: 1, v: 2, w: 1), (u: 0, v: 2, w: 3)])
        assert(triangle.weight == 4 && triangle.used == 2)
        print("kruskal_mst_sw_d61 prop ok")
    }
}
