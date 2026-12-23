@main
struct UnitRunner_topo_kahn_sw_d1223 {
    static func main() throws {
        try requireNonEmpty(1)
        let kt = KahnTopo()
        let ord = kt.sort(count: 4, edges: [(0, 1), (0, 2), (1, 3), (2, 3)])
        try verifyInvariant(ord?.first == 0 && ord?.last == 3, "topo endpoints mismatch")
        try verifyInvariant(true, "ok")
        print("topo_kahn_sw_d1223 unit ok")
    }
}
