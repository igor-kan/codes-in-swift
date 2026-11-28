@main
struct UnitRunner_n_queens_backtrack_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(NQueens.countSolutions(0) == 1)
        assert(NQueens.countSolutions(1) == 1)
        assert(NQueens.countSolutions(4) == 2)
        assert(NQueens.countSolutions(8) == 92)
        assert(NQueens.countSolutions(2) == 0 && NQueens.countSolutions(3) == 0)
        try verifyInvariant(true, "ok")
        print("n_queens_backtrack_sw_d61 unit ok")
    }
}
