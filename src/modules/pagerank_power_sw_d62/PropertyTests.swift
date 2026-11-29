@main
struct PropRunner_pagerank_power_sw_d62 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let star = PageRank.rank(edges: [(from: 0, to: 1), (from: 0, to: 2), (from: 1, to: 2)], nodes: 3)
        assert(star[2] > star[1] && star[1] > star[0])
        assert(PageRank.rank(edges: [], nodes: 0).isEmpty)
        let isolated = PageRank.rank(edges: [], nodes: 4)
        assert(abs(isolated.reduce(0.0, +) - 1.0) < 1e-9)
        assert(isolated.allSatisfy { abs($0 - 0.25) < 1e-9 })
        assert(abs(star.reduce(0.0, +) - 1.0) < 1e-9)
        print("pagerank_power_sw_d62 prop ok")
    }
}
