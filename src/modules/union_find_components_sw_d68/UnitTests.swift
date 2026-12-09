@main
struct UnitRunner_union_find_components_sw_d68 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(UnionFindComponents.count(5, []) == 5)
        assert(UnionFindComponents.count(5, [(0, 1), (1, 2)]) == 3)
        assert(UnionFindComponents.count(5, [(0, 1), (1, 2), (2, 3), (3, 4)]) == 1)
        assert(UnionFindComponents.count(4, [(0, 1), (2, 3), (0, 1)]) == 2)
        var ds = DisjointSet(count: 3)
        assert(!ds.connected(0, 1))
        _ = ds.union(0, 1)
        assert(ds.connected(0, 1) && ds.components == 2)
        try verifyInvariant(true, "ok")
        print("union_find_components_sw_d68 unit ok")
    }
}
