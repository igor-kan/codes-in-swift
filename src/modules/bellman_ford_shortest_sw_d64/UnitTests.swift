@main
struct UnitRunner_bellman_ford_shortest_sw_d64 {
    static func main() throws {
        try requireNonEmpty(1)
        let edges = [
            WeightedArc(from: 0, to: 1, weight: 4),
            WeightedArc(from: 0, to: 2, weight: 5),
            WeightedArc(from: 1, to: 2, weight: -3),
            WeightedArc(from: 2, to: 3, weight: 2)
        ]
        let result = BellmanFord.shortestPaths(vertexCount: 4, edges: edges, source: 0)
        assert(result.distances[0] == 0)
        assert(result.distances[1] == 4)
        assert(result.distances[2] == 1)
        assert(result.distances[3] == 3)
        assert(!result.hasNegativeCycle)
        try verifyInvariant(true, "ok")
        print("bellman_ford_shortest_sw_d64 unit ok")
    }
}
