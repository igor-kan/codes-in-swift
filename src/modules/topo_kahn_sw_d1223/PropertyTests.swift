@main
struct PropRunner_topo_kahn_sw_d1223 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let kt = KahnTopo()
        try verifyInvariant(kt.sort(count: 2, edges: [(0, 1), (1, 0)]) == nil, "cycle not rejected")
        print("topo_kahn_sw_d1223 prop ok")
    }
}
