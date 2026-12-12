public final class PushRelabel {
    private struct Edge { var to: Int; var rev: Int; var cap: Int }
    private let n: Int
    private var adj: [[Edge]]

    public init(n: Int) {
        self.n = n
        self.adj = Array(repeating: [], count: n)
    }

    public func addEdge(_ u: Int, _ v: Int, _ cap: Int) {
        precondition(u >= 0 && u < n && v >= 0 && v < n)
        precondition(cap >= 0)
        adj[u].append(Edge(to: v, rev: adj[v].count, cap: cap))
        adj[v].append(Edge(to: u, rev: adj[u].count - 1, cap: 0))
    }

    public func maxFlow(s: Int, t: Int) -> Int {
        precondition(s >= 0 && s < n && t >= 0 && t < n && s != t)
        var height = [Int](repeating: 0, count: n)
        var excess = [Int](repeating: 0, count: n)
        var current = [Int](repeating: 0, count: n)
        height[s] = n
        for i in 0..<adj[s].count {
            let f = adj[s][i].cap
            if f > 0 {
                let to = adj[s][i].to
                let rev = adj[s][i].rev
                adj[s][i].cap = 0
                adj[to][rev].cap += f
                excess[to] += f
                excess[s] -= f
            }
        }
        var queue = [Int]()
        var head = 0
        var queued = [Bool](repeating: false, count: n)
        func enqueue(_ u: Int) {
            if u != s && u != t && excess[u] > 0 && !queued[u] {
                queued[u] = true
                queue.append(u)
            }
        }
        for u in 0..<n { enqueue(u) }
        while head < queue.count {
            let u = queue[head]
            head += 1
            queued[u] = false
            var guardCount = 0
            let limit = 8 * n + 8
            while excess[u] > 0 && guardCount < limit {
                guardCount += 1
                if current[u] < adj[u].count {
                    let e = adj[u][current[u]]
                    if e.cap > 0 && height[u] == height[e.to] + 1 {
                        let d = min(excess[u], e.cap)
                        adj[u][current[u]].cap -= d
                        adj[e.to][e.rev].cap += d
                        excess[u] -= d
                        excess[e.to] += d
                        enqueue(e.to)
                    } else {
                        current[u] += 1
                    }
                } else {
                    var best = Int.max
                    for e in adj[u] where e.cap > 0 { best = min(best, height[e.to]) }
                    height[u] = best == Int.max ? 2 * n + 1 : best + 1
                    current[u] = 0
                }
            }
            if excess[u] > 0 { enqueue(u) }
        }
        return excess[t]
    }
}
