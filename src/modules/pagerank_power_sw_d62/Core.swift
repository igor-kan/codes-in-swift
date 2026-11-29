public enum PageRank {
    public static func rank(edges: [(from: Int, to: Int)], nodes: Int, damping: Double = 0.85, iterations: Int = 100) -> [Double] {
        guard nodes > 0 else { return [] }
        var outgoing = [[Int]](repeating: [], count: nodes)
        for e in edges where e.from >= 0 && e.from < nodes && e.to >= 0 && e.to < nodes {
            outgoing[e.from].append(e.to)
        }
        var scores = [Double](repeating: 1.0 / Double(nodes), count: nodes)
        let base = (1.0 - damping) / Double(nodes)
        for _ in 0..<iterations {
            var next = [Double](repeating: base, count: nodes)
            var dangling = 0.0
            for i in 0..<nodes where outgoing[i].isEmpty {
                dangling += scores[i]
            }
            let danglingShare = damping * dangling / Double(nodes)
            for i in 0..<nodes {
                next[i] += danglingShare
            }
            for source in 0..<nodes where !outgoing[source].isEmpty {
                let share = damping * scores[source] / Double(outgoing[source].count)
                for target in outgoing[source] {
                    next[target] += share
                }
            }
            scores = next
        }
        return scores
    }
}
