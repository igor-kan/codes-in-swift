@main
struct PropRunner_min_cost_flow_ssp_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let chain = MinCostFlow(n: 3)
        chain.addEdge(0, 1, cap: 5, cost: 2)
        chain.addEdge(1, 2, cap: 5, cost: 3)
        let c = chain.solve(source: 0, sink: 2)
        assert(c.flow == 5 && c.cost == 25)
        let empty = MinCostFlow(n: 2)
        let e = empty.solve(source: 0, sink: 1)
        assert(e.flow == 0 && e.cost == 0)
        print("min_cost_flow_ssp_sw_d61 prop ok")
    }
}
