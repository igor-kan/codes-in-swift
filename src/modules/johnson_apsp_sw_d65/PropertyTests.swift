@main
struct PropRunner_johnson_apsp_sw_d65 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let negativeCycle = [(0, 1, 1), (1, 2, -2), (2, 1, -2)]
        assert(JohnsonApsp.solve(vertexCount: 3, edges: negativeCycle).hasNegativeCycle)
        let single = JohnsonApsp.solve(vertexCount: 1, edges: [])
        assert(single.distances.count == 1)
        assert(single.distances[0][0] == 0)
        let unreachable = JohnsonApsp.solve(vertexCount: 2, edges: [(0, 1, 3)])
        assert(unreachable.distances[1][0] == Int.max / 4)
        assert(JohnsonApsp.solve(vertexCount: 0, edges: []).distances.isEmpty)
        print("johnson_apsp_sw_d65 prop ok")
    }
}
