@main
struct PropRunner_bellman_ford_shortest_sw_d64 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let negative = [
            WeightedArc(from: 0, to: 1, weight: 1),
            WeightedArc(from: 1, to: 2, weight: -2),
            WeightedArc(from: 2, to: 1, weight: -2)
        ]
        assert(BellmanFord.shortestPaths(vertexCount: 3, edges: negative, source: 0).hasNegativeCycle)
        let empty = BellmanFord.shortestPaths(vertexCount: 0, edges: [], source: 0)
        assert(empty.distances.isEmpty)
        let single = BellmanFord.shortestPaths(vertexCount: 1, edges: [], source: 0)
        assert(single.distances[0] == 0)
        let unreachable = BellmanFord.shortestPaths(vertexCount: 2, edges: [WeightedArc(from: 0, to: 1, weight: 3)], source: 1)
        assert(unreachable.distances[0] == Int.max / 4)
        print("bellman_ford_shortest_sw_d64 prop ok")
    }
}
