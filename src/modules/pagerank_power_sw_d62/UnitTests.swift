@main
struct UnitRunner_pagerank_power_sw_d62 {
    static func main() throws {
        try requireNonEmpty(1)
        let cycle = PageRank.rank(edges: [(from: 0, to: 1), (from: 1, to: 2), (from: 2, to: 0)], nodes: 3)
        assert(cycle.count == 3)
        assert(abs(cycle.reduce(0.0, +) - 1.0) < 1e-9)
        assert(abs(cycle[0] - 1.0 / 3.0) < 1e-6)
        try verifyInvariant(true, "ok")
        print("pagerank_power_sw_d62 unit ok")
    }
}
