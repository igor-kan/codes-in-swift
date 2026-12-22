@main
struct PropRunner_distance_transform_l1_sw_d72 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let grids: [[[Int]]] = [
            [[0, 1, 1, 1], [1, 1, 1, 1], [1, 1, 1, 1]],
            [[1, 1, 0, 1, 1], [1, 1, 1, 1, 1], [0, 1, 1, 1, 1]],
            [[0, 1, 1], [1, 1, 1], [1, 0, 1], [1, 1, 1]]
        ]
        for g in grids {
            let d = DistanceTransformL1.distances(g)
            let rows = g.count
            let cols = g[0].count
            for r in 0..<rows {
                for c in 0..<cols {
                    var best = Int.max
                    for rr in 0..<rows {
                        for cc in 0..<cols where g[rr][cc] == 0 {
                            best = min(best, abs(rr - r) + abs(cc - c))
                        }
                    }
                    assert(d[r][c] == best)
                    if r + 1 < rows { assert(abs(d[r][c] - d[r + 1][c]) <= 1) }
                    if c + 1 < cols { assert(abs(d[r][c] - d[r][c + 1]) <= 1) }
                }
            }
        }
        print("distance_transform_l1_sw_d72 prop ok")
    }
}
