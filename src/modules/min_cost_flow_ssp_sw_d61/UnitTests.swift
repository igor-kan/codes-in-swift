@main
struct UnitRunner_min_cost_flow_ssp_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        let mcf = MinCostFlow(n: 4)
        mcf.addEdge(0, 1, cap: 2, cost: 1); mcf.addEdge(0, 2, cap: 1, cost: 2)
        mcf.addEdge(1, 2, cap: 1, cost: 1); mcf.addEdge(1, 3, cap: 1, cost: 3)
        mcf.addEdge(2, 3, cap: 2, cost: 1)
        let r = mcf.solve(source: 0, sink: 3)
        assert(r.flow == 3 && r.cost == 10)
        try verifyInvariant(true, "ok")
        print("min_cost_flow_ssp_sw_d61 unit ok")
    }
}
