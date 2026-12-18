public final class DialShortestPath {
    private struct Edge {
        let to: Int
        let weight: Int
    }

    private let n: Int
    private var adj: [[Edge]]

    public init(n: Int) {
        self.n = n
        self.adj = Array(repeating: [], count: n)
    }

    public func addEdge(_ u: Int, _ v: Int, _ w: Int) {
        precondition(u >= 0 && u < n && v >= 0 && v < n && w >= 0)
        adj[u].append(Edge(to: v, weight: w))
    }

    public func shortest(from source: Int, maxWeight: Int) -> [Int] {
        precondition(source >= 0 && source < n && maxWeight >= 0)
        let inf = Int.max / 4
        let bucketCount = maxWeight * max(n, 1) + 1
        var dist = [Int](repeating: inf, count: n)
        var buckets = [[Int]](repeating: [], count: bucketCount)
        var pending = 1
        var current = 0
        dist[source] = 0
        buckets[0].append(source)
        while pending > 0 {
            while pending > 0 && buckets[current % bucketCount].isEmpty {
                current += 1
            }
            if pending <= 0 { break }
            let u = buckets[current % bucketCount].removeLast()
            pending -= 1
            if current > dist[u] { continue }
            for e in adj[u] {
                let nd = current + e.weight
                if nd < dist[e.to] {
                    dist[e.to] = nd
                    buckets[nd % bucketCount].append(e.to)
                    pending += 1
                }
            }
        }
        return dist.map { $0 >= inf ? -1 : $0 }
    }
}
