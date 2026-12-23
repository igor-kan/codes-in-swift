public struct KahnTopo: Sendable, TaggedAlgorithm {
    public init() {}
    public func sort(count n: Int, edges: [(Int, Int)]) -> [Int]? {
        var adj = Array(repeating: [Int](), count: n)
        var indeg = Array(repeating: 0, count: n)
        for (u, v) in edges { adj[u].append(v); indeg[v] += 1 }
        var q: [Int] = []
        for i in 0..<n where indeg[i] == 0 { q.append(i) }
        var head = 0, out: [Int] = []
        while head < q.count {
            let u = q[head]; head += 1; out.append(u)
            for v in adj[u] { indeg[v] -= 1; if indeg[v] == 0 { q.append(v) } }
        }
        return out.count == n ? out : nil
    }
}
