@main
struct PropRunner_push_relabel_flow_sw_d70 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let g = PushRelabel(n: 5)
        g.addEdge(0, 1, 3); g.addEdge(0, 2, 2); g.addEdge(1, 3, 2)
        g.addEdge(2, 3, 1); g.addEdge(3, 4, 10)
        assert(g.maxFlow(s: 0, t: 4) == 5)
        let zero = PushRelabel(n: 2)
        zero.addEdge(0, 1, 0)
        assert(zero.maxFlow(s: 0, t: 1) == 0)
        print("push_relabel_flow_sw_d70 prop ok")
    }
}
