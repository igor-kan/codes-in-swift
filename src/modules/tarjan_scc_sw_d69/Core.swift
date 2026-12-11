public enum TarjanScc {
    public static func countComponents(_ n: Int, _ edges: [(Int, Int)]) -> Int {
        guard n > 0 else { return 0 }
        var adj = Array(repeating: [Int](), count: n)
        for (u, v) in edges where u >= 0 && u < n && v >= 0 && v < n {
            adj[u].append(v)
        }
        var index = 0
        var indices = [Int](repeating: -1, count: n)
        var low = [Int](repeating: 0, count: n)
        var onStack = [Bool](repeating: false, count: n)
        var stack = [Int]()
        var components = 0
        func strongConnect(_ v: Int) {
            indices[v] = index
            low[v] = index
            index += 1
            stack.append(v)
            onStack[v] = true
            for w in adj[v] {
                if indices[w] == -1 {
                    strongConnect(w)
                    low[v] = min(low[v], low[w])
                } else if onStack[w] {
                    low[v] = min(low[v], indices[w])
                }
            }
            if low[v] == indices[v] {
                components += 1
                while true {
                    let w = stack.removeLast()
                    onStack[w] = false
                    if w == v { break }
                }
            }
        }
        for v in 0..<n where indices[v] == -1 {
            strongConnect(v)
        }
        return components
    }
}
