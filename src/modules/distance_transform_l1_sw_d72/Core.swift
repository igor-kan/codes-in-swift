public enum DistanceTransformL1 {
    public static func distances(_ grid: [[Int]]) -> [[Int]] {
        let rows = grid.count
        if rows == 0 { return [] }
        let cols = grid[0].count
        if cols == 0 { return grid }
        let hasSource = grid.contains { $0.contains(0) }
        if !hasSource {
            return grid.map { _ in [Int](repeating: -1, count: cols) }
        }
        let inf = rows + cols + 10
        var d = grid.map { row in row.map { $0 == 0 ? 0 : inf } }
        for r in 0..<rows {
            for c in 0..<cols {
                if r > 0 { d[r][c] = min(d[r][c], d[r - 1][c] + 1) }
                if c > 0 { d[r][c] = min(d[r][c], d[r][c - 1] + 1) }
            }
        }
        for r in stride(from: rows - 1, through: 0, by: -1) {
            for c in stride(from: cols - 1, through: 0, by: -1) {
                if r + 1 < rows { d[r][c] = min(d[r][c], d[r + 1][c] + 1) }
                if c + 1 < cols { d[r][c] = min(d[r][c], d[r][c + 1] + 1) }
            }
        }
        return d
    }
}
