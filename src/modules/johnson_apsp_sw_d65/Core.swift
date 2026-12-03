public struct JohnsonResult: Sendable {
    public let distances: [[Int]]
    public let hasNegativeCycle: Bool
    public init(distances: [[Int]], hasNegativeCycle: Bool) {
        self.distances = distances
        self.hasNegativeCycle = hasNegativeCycle
    }
}

public enum JohnsonApsp {
    public static func solve(vertexCount n: Int, edges: [(Int, Int, Int)]) -> JohnsonResult {
        let inf = Int.max / 4
        if n <= 0 { return JohnsonResult(distances: [], hasNegativeCycle: false) }
        var h = [Int](repeating: 0, count: n + 1)
        var augmented = edges
        for v in 0..<n { augmented.append((n, v, 0)) }
        for _ in 0..<n {
            var changed = false
            for (u, v, w) in augmented {
                if h[u] != inf && h[u] + w < h[v] {
                    h[v] = h[u] + w
                    changed = true
                }
            }
            if !changed { break }
        }
        for (u, v, w) in augmented {
            if h[u] != inf && h[u] + w < h[v] {
                return JohnsonResult(distances: [], hasNegativeCycle: true)
            }
        }
        var adj = Array(repeating: [(Int, Int)](), count: n)
        for (u, v, w) in edges {
            adj[u].append((v, w + h[u] - h[v]))
        }
        var distances = Array(repeating: [Int](repeating: inf, count: n), count: n)
        for s in 0..<n {
            var d = [Int](repeating: inf, count: n)
            var visited = [Bool](repeating: false, count: n)
            d[s] = 0
            for _ in 0..<n {
                var u = -1
                var best = inf
                for i in 0..<n where !visited[i] && d[i] < best {
                    best = d[i]
                    u = i
                }
                if u == -1 { break }
                visited[u] = true
                for (v, w) in adj[u] where d[u] + w < d[v] {
                    d[v] = d[u] + w
                }
            }
            for v in 0..<n where d[v] < inf {
                distances[s][v] = d[v] - h[s] + h[v]
            }
        }
        return JohnsonResult(distances: distances, hasNegativeCycle: false)
    }
}
