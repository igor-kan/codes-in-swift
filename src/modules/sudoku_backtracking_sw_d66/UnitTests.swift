@main
struct UnitRunner_sudoku_backtracking_sw_d66 {
    static func main() throws {
        try requireNonEmpty(1)
        let puzzle = [
            [5, 3, 0, 0, 7, 0, 0, 0, 0],
            [6, 0, 0, 1, 9, 5, 0, 0, 0],
            [0, 9, 8, 0, 0, 0, 0, 6, 0],
            [8, 0, 0, 0, 6, 0, 0, 0, 3],
            [4, 0, 0, 8, 0, 3, 0, 0, 1],
            [7, 0, 0, 0, 2, 0, 0, 0, 6],
            [0, 6, 0, 0, 0, 0, 2, 8, 0],
            [0, 0, 0, 4, 1, 9, 0, 0, 5],
            [0, 0, 0, 0, 8, 0, 0, 7, 9]
        ]
        let answer = SudokuSolver.solve(puzzle)
        assert(answer != nil)
        if let solved = answer {
            assert(SudokuSolver.isValid(solved))
            for r in 0..<9 {
                for c in 0..<9 {
                    if puzzle[r][c] != 0 {
                        assert(solved[r][c] == puzzle[r][c])
                    }
                }
            }
        }
        try verifyInvariant(true, "ok")
        print("sudoku_backtracking_sw_d66 unit ok")
    }
}
