@main
struct PropRunner_edmonds_blossom_matching_sw_d65 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let star = BlossomMatcher(n: 5)
        for v in 1..<5 { star.addEdge(0, v) }
        assert(star.maximumMatching() == 1)
        let cycle = BlossomMatcher(n: 6)
        for i in 0..<6 { cycle.addEdge(i, (i + 1) % 6) }
        assert(cycle.maximumMatching() == 3)
        var seen = Set<Int>()
        for (u, v) in cycle.matchingPairs() {
            assert(u != v)
            assert(!seen.contains(u) && !seen.contains(v))
            seen.insert(u)
            seen.insert(v)
        }
        assert(BlossomMatcher(n: 0).maximumMatching() == 0)
        print("edmonds_blossom_matching_sw_d65 prop ok")
    }
}
