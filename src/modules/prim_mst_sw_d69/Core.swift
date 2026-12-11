public enum PrimMst {
    public static func totalWeight(_ n: Int, _ edges: [(Int, Int, Int)]) -> Int {
        guard n > 0 else { return 0 }
        var adj = Array(repeating: [(Int, Int)](), count: n)
        for (u, v, w) in edges where u >= 0 && u < n && v >= 0 && v < n && w >= 0 {
            adj[u].append((v, w))
            adj[v].append((u, w))
        }
        var inTree = [Bool](repeating: false, count: n)
        var best = [Int](repeating: Int.max, count: n)
        var total = 0
        for root in 0..<n where !inTree[root] {
            best[root] = 0
            for _ in 0..<n {
                var u = -1
                for v in 0..<n where !inTree[v] && (u == -1 || best[v] < best[u]) {
                    u = v
                }
                if u == -1 || best[u] == Int.max { break }
                inTree[u] = true
                total += best[u]
                for (v, w) in adj[u] where !inTree[v] && w < best[v] {
                    best[v] = w
                }
            }
        }
        return total
    }
}
