public enum GameOfLife {
    public static func step(_ grid: [[Bool]]) -> [[Bool]] {
        let rows = grid.count
        guard rows > 0 else { return grid }
        let cols = grid[0].count
        var next = grid
        for r in 0..<rows {
            for c in 0..<cols {
                var live = 0
                for dr in -1...1 {
                    for dc in -1...1 {
                        if dr == 0 && dc == 0 { continue }
                        let nr = r + dr
                        let nc = c + dc
                        if nr >= 0 && nr < rows && nc >= 0 && nc < cols && grid[nr][nc] {
                            live += 1
                        }
                    }
                }
                if grid[r][c] {
                    next[r][c] = live == 2 || live == 3
                } else {
                    next[r][c] = live == 3
                }
            }
        }
        return next
    }

    public static func population(_ grid: [[Bool]]) -> Int {
        return grid.reduce(0) { $0 + $1.filter { $0 }.count }
    }
}
