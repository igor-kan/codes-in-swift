@main
struct UnitRunner_edmonds_blossom_matching_sw_d65 {
    static func main() throws {
        try requireNonEmpty(1)
        let triangle = BlossomMatcher(n: 3)
        triangle.addEdge(0, 1); triangle.addEdge(1, 2); triangle.addEdge(2, 0)
        assert(triangle.maximumMatching() == 1)
        assert(triangle.matchingPairs().count == 1)
        let path = BlossomMatcher(n: 4)
        path.addEdge(0, 1); path.addEdge(1, 2); path.addEdge(2, 3)
        assert(path.maximumMatching() == 2)
        for (u, v) in path.matchingPairs() { assert(u != v) }
        try verifyInvariant(true, "ok")
        print("edmonds_blossom_matching_sw_d65 unit ok")
    }
}
