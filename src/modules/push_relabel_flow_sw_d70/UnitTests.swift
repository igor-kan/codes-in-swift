@main
struct UnitRunner_push_relabel_flow_sw_d70 {
    static func main() throws {
        try requireNonEmpty(1)
        let g1 = PushRelabel(n: 4)
        g1.addEdge(0, 1, 10); g1.addEdge(0, 2, 10); g1.addEdge(1, 2, 2)
        g1.addEdge(1, 3, 8); g1.addEdge(2, 3, 10)
        assert(g1.maxFlow(s: 0, t: 3) == 18)
        let g2 = PushRelabel(n: 3)
        g2.addEdge(0, 1, 7); g2.addEdge(1, 2, 5); g2.addEdge(0, 2, 2)
        assert(g2.maxFlow(s: 0, t: 2) == 7)
        try verifyInvariant(true, "ok")
        print("push_relabel_flow_sw_d70 unit ok")
    }
}
