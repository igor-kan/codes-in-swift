@main
struct PropRunner_skip_list_set_sw_d64 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let set = SkipSet(levels: 4)
        assert(!set.remove(1))
        assert(set.insert(2))
        assert(!set.insert(2))
        assert(set.remove(2))
        assert(set.orderedValues().isEmpty)
        assert(set.count == 0)
        print("skip_list_set_sw_d64 prop ok")
    }
}
