@main
struct PropRunner_n_queens_backtrack_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        for n in 4...8 {
            assert(NQueens.countSolutions(n) > 0)
        }
        assert(NQueens.countSolutions(5) == 10)
        assert(NQueens.countSolutions(6) == 4)
        assert(NQueens.countSolutions(7) == 40)
        print("n_queens_backtrack_sw_d61 prop ok")
    }
}
