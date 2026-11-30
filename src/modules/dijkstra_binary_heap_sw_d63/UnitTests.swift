@main
struct UnitRunner_dijkstra_binary_heap_sw_d63 {
    static func main() throws {
        try requireNonEmpty(1)
        let graph: [[DijkstraEdge]] = [
            [DijkstraEdge(to: 1, weight: 4), DijkstraEdge(to: 2, weight: 1)],
            [DijkstraEdge(to: 3, weight: 1)],
            [DijkstraEdge(to: 1, weight: 2), DijkstraEdge(to: 3, weight: 5)],
            []
        ]
        let dist = Dijkstra.shortestPaths(adjacency: graph, source: 0)
        assert(dist[0] == 0)
        assert(dist[1] == 3)
        assert(dist[2] == 1)
        assert(dist[3] == 4)
        try verifyInvariant(true, "ok")
        print("dijkstra_binary_heap_sw_d63 unit ok")
    }
}
