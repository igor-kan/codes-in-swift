@main
struct PropRunner_dial_bucket_shortest_sw_d71 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let g = DialShortestPath(n: 5)
        let edges: [(Int, Int, Int)] = [(0, 1, 2), (1, 2, 2), (0, 2, 5), (2, 3, 1), (3, 4, 3), (1, 3, 6)]
        for e in edges { g.addEdge(e.0, e.1, e.2) }
        let d = g.shortest(from: 0, maxWeight: 6)
        assert(d == [0, 2, 4, 5, 8])
        assert(g.shortest(from: 4, maxWeight: 6) == [-1, -1, -1, -1, 0])
        let single = DialShortestPath(n: 1)
        assert(single.shortest(from: 0, maxWeight: 0) == [0])
        print("dial_bucket_shortest_sw_d71 prop ok")
    }
}
