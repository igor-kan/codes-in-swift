@main
struct PropRunner_dijkstra_binary_heap_sw_d63 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(Dijkstra.shortestPaths(adjacency: [], source: 0).isEmpty)
        let single = Dijkstra.shortestPaths(adjacency: [[]], source: 0)
        assert(single[0] == 0)
        let unreachable = Dijkstra.shortestPaths(adjacency: [[], []], source: 0)
        assert(unreachable[1] == Int.max / 4)
        let outOfRange = Dijkstra.shortestPaths(adjacency: [[]], source: 5)
        assert(outOfRange[0] == Int.max / 4)
        print("dijkstra_binary_heap_sw_d63 prop ok")
    }
}
