public final class MinCostFlow {
    struct Edge { var to: Int; var rev: Int; var cap: Int; var cost: Int }
    private var graph: [[Edge]]
    public init(n: Int) {
        self.graph = Array(repeating: [], count: n)
    }
    public func addEdge(_ u: Int, _ v: Int, cap: Int, cost: Int) {
        graph[u].append(Edge(to: v, rev: graph[v].count, cap: cap, cost: cost))
        graph[v].append(Edge(to: u, rev: graph[u].count - 1, cap: 0, cost: -cost))
    }
    public func solve(source: Int, sink: Int) -> (flow: Int, cost: Int) {
        let n = graph.count
        let inf = Int.max / 4
        var totalFlow = 0
        var totalCost = 0
        while true {
            var dist = [Int](repeating: inf, count: n)
            var inQueue = [Bool](repeating: false, count: n)
            var prevVertex = [Int](repeating: -1, count: n)
            var prevEdge = [Int](repeating: -1, count: n)
            dist[source] = 0
            var queue = [source]
            inQueue[source] = true
            var head = 0
            while head < queue.count {
                let u = queue[head]
                head += 1
                inQueue[u] = false
                for (idx, e) in graph[u].enumerated() where e.cap > 0 && dist[u] + e.cost < dist[e.to] {
                    dist[e.to] = dist[u] + e.cost
                    prevVertex[e.to] = u
                    prevEdge[e.to] = idx
                    if !inQueue[e.to] {
                        inQueue[e.to] = true
                        queue.append(e.to)
                    }
                }
            }
            if dist[sink] >= inf / 2 { break }
            var push = inf
            var v = sink
            while v != source {
                let u = prevVertex[v]
                push = min(push, graph[u][prevEdge[v]].cap)
                v = u
            }
            v = sink
            while v != source {
                let u = prevVertex[v]
                let idx = prevEdge[v]
                let rev = graph[u][idx].rev
                graph[u][idx].cap -= push
                graph[v][rev].cap += push
                v = u
            }
            totalFlow += push
            totalCost += push * dist[sink]
        }
        return (totalFlow, totalCost)
    }
}
