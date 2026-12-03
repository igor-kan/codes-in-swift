@main
struct UnitRunner_johnson_apsp_sw_d65 {
    static func main() throws {
        try requireNonEmpty(1)
        let edges = [(0, 1, 4), (0, 2, 5), (1, 2, -3), (2, 3, 2)]
        let result = JohnsonApsp.solve(vertexCount: 4, edges: edges)
        assert(!result.hasNegativeCycle)
        assert(result.distances[0][0] == 0)
        assert(result.distances[0][1] == 4)
        assert(result.distances[0][2] == 1)
        assert(result.distances[0][3] == 3)
        assert(result.distances[1][2] == -3)
        assert(result.distances[2][3] == 2)
        try verifyInvariant(true, "ok")
        print("johnson_apsp_sw_d65 unit ok")
    }
}
