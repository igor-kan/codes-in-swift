@main
struct UnitRunner_skip_list_set_sw_d64 {
    static func main() throws {
        try requireNonEmpty(1)
        let set = SkipSet(levels: 6)
        for v in [5, 1, 9, 3, 7] {
            assert(set.insert(v))
        }
        assert(set.contains(9))
        assert(!set.contains(4))
        assert(set.orderedValues() == [1, 3, 5, 7, 9])
        assert(set.count == 5)
        try verifyInvariant(true, "ok")
        print("skip_list_set_sw_d64 unit ok")
    }
}
