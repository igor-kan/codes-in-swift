public struct WeightedArc: Sendable {
    public let from: Int
    public let to: Int
    public let weight: Int
    public init(from: Int, to: Int, weight: Int) {
        self.from = from
        self.to = to
        self.weight = weight
    }
}

public struct BellmanFordResult: Sendable {
    public let distances: [Int]
    public let hasNegativeCycle: Bool
    public init(distances: [Int], hasNegativeCycle: Bool) {
        self.distances = distances
        self.hasNegativeCycle = hasNegativeCycle
    }
}

public enum BellmanFord {
    public static func shortestPaths(vertexCount: Int, edges: [WeightedArc], source: Int) -> BellmanFordResult {
        let inf = Int.max / 4
        var dist = [Int](repeating: inf, count: vertexCount)
        if source >= 0 && source < vertexCount {
            dist[source] = 0
        }
        if vertexCount > 0 {
            for _ in 0..<(vertexCount - 1) {
                var changed = false
                for e in edges {
                    if e.from < 0 || e.from >= vertexCount || e.to < 0 || e.to >= vertexCount { continue }
                    if dist[e.from] >= inf { continue }
                    let candidate = dist[e.from] + e.weight
                    if candidate < dist[e.to] {
                        dist[e.to] = candidate
                        changed = true
                    }
                }
                if !changed { break }
            }
        }
        var hasNegativeCycle = false
        for e in edges {
            if e.from < 0 || e.from >= vertexCount || e.to < 0 || e.to >= vertexCount { continue }
            if dist[e.from] >= inf { continue }
            if dist[e.from] + e.weight < dist[e.to] {
                hasNegativeCycle = true
                break
            }
        }
        return BellmanFordResult(distances: dist, hasNegativeCycle: hasNegativeCycle)
    }
}
