@main
struct UnitRunner_tarjan_scc_sw_d69 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(TarjanScc.countComponents(5, [(0, 1), (1, 2), (2, 0), (3, 4)]) == 3)
        assert(TarjanScc.countComponents(4, [(0, 1), (1, 2), (2, 3)]) == 4)
        assert(TarjanScc.countComponents(3, []) == 3)
        assert(TarjanScc.countComponents(0, []) == 0)
        try verifyInvariant(true, "ok")
        print("tarjan_scc_sw_d69 unit ok")
    }
}
