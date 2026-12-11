@main
struct UnitRunner_next_greater_sw_d69 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(NextGreater.toRight([2, 1, 2, 4, 3]) == [4, 2, 4, -1, -1])
        assert(NextGreater.toRight([5, 4, 3]) == [-1, -1, -1])
        assert(NextGreater.toRight([1, 3, 2, 4]) == [3, 4, 4, -1])
        assert(NextGreater.toRight([]) == [])
        try verifyInvariant(true, "ok")
        print("next_greater_sw_d69 unit ok")
    }
}
