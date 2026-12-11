@main
struct PropRunner_tarjan_scc_sw_d69 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let cyclic = TarjanScc.countComponents(6, [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3)])
        assert(cyclic == 2)
        for n in 1...8 {
            assert(TarjanScc.countComponents(n, []) == n)
        }
        let twoCycles = TarjanScc.countComponents(4, [(0, 1), (1, 0), (2, 3), (3, 2)])
        assert(twoCycles == 2)
        assert(TarjanScc.countComponents(1, [(0, 0)]) == 1)
        print("tarjan_scc_sw_d69 prop ok")
    }
}
