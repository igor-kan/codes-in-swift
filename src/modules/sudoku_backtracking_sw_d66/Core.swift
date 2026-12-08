public enum SudokuSolver {
    public static func isValid(_ board: [[Int]]) -> Bool {
        guard board.count == 9, board.allSatisfy({ $0.count == 9 }) else { return false }
        for index in 0..<9 {
            var rowSeen = Set<Int>()
            var colSeen = Set<Int>()
            for offset in 0..<9 {
                let rowValue = board[index][offset]
                if rowValue != 0 && !rowSeen.insert(rowValue).inserted { return false }
                let colValue = board[offset][index]
                if colValue != 0 && !colSeen.insert(colValue).inserted { return false }
            }
        }
        for boxRow in stride(from: 0, to: 9, by: 3) {
            for boxCol in stride(from: 0, to: 9, by: 3) {
                var boxSeen = Set<Int>()
                for r in boxRow..<(boxRow + 3) {
                    for c in boxCol..<(boxCol + 3) {
                        let value = board[r][c]
                        if value != 0 && !boxSeen.insert(value).inserted { return false }
                    }
                }
            }
        }
        return true
    }

    public static func solve(_ board: [[Int]]) -> [[Int]]? {
        guard board.count == 9, board.allSatisfy({ $0.count == 9 }), isValid(board) else { return nil }
        var grid = board
        func canPlace(_ row: Int, _ col: Int, _ value: Int) -> Bool {
            for k in 0..<9 {
                if grid[row][k] == value || grid[k][col] == value { return false }
            }
            let boxRow = (row / 3) * 3
            let boxCol = (col / 3) * 3
            for r in boxRow..<(boxRow + 3) {
                for c in boxCol..<(boxCol + 3) {
                    if grid[r][c] == value { return false }
                }
            }
            return true
        }
        func backtrack() -> Bool {
            var targetRow = -1
            var targetCol = -1
            outer: for r in 0..<9 {
                for c in 0..<9 {
                    if grid[r][c] == 0 {
                        targetRow = r
                        targetCol = c
                        break outer
                    }
                }
            }
            if targetRow == -1 { return true }
            for value in 1...9 where canPlace(targetRow, targetCol, value) {
                grid[targetRow][targetCol] = value
                if backtrack() { return true }
                grid[targetRow][targetCol] = 0
            }
            return false
        }
        return backtrack() ? grid : nil
    }
}
