@main
struct UnitRunner_dial_bucket_shortest_sw_d71 {
    static func main() throws {
        try requireNonEmpty(1)
        let g = DialShortestPath(n: 4)
        g.addEdge(0, 1, 4); g.addEdge(0, 2, 1); g.addEdge(2, 1, 2)
        g.addEdge(1, 3, 1); g.addEdge(2, 3, 5)
        let d = g.shortest(from: 0, maxWeight: 5)
        assert(d == [0, 3, 1, 4])
        let lone = DialShortestPath(n: 2)
        lone.addEdge(0, 1, 7)
        assert(lone.shortest(from: 0, maxWeight: 7) == [0, 7])
        try verifyInvariant(true, "ok")
        print("dial_bucket_shortest_sw_d71 unit ok")
    }
}
