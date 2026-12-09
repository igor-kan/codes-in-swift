@main
struct PropRunner_union_find_components_sw_d68 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let tests: [(Int, [(Int, Int)])] = [(6, [(0, 1), (1, 2), (3, 4)]), (3, []), (2, [(0, 1)])]
        for (n, edges) in tests {
            let c = UnionFindComponents.count(n, edges)
            assert(c >= 1 && c <= n)
        }
        assert(UnionFindComponents.count(6, [(0, 1), (1, 2), (2, 0), (4, 5)]) == 3)
        for n in 1...8 {
            assert(UnionFindComponents.count(n, []) == n)
        }
        print("union_find_components_sw_d68 prop ok")
    }
}
