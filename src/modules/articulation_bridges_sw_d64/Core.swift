public struct ArticulationResult: Sendable {
    public let points: [Int]
    public let bridges: [(Int, Int)]
    public init(points: [Int], bridges: [(Int, Int)]) {
        self.points = points
        self.bridges = bridges
    }
}

public final class ArticulationDetector {
    private let n: Int
    private var adj: [[Int]]

    public init(n: Int) {
        self.n = n
        self.adj = Array(repeating: [], count: n)
    }

    public func addEdge(_ u: Int, _ v: Int) {
        guard u >= 0, u < n, v >= 0, v < n else { return }
        adj[u].append(v)
        adj[v].append(u)
    }

    public func analyze() -> ArticulationResult {
        var tin = [Int](repeating: -1, count: n)
        var low = [Int](repeating: 0, count: n)
        var isCut = [Bool](repeating: false, count: n)
        var timer = 0
        var bridges: [(Int, Int)] = []
        func dfs(_ v: Int, _ parent: Int) {
            tin[v] = timer
            low[v] = timer
            timer += 1
            var children = 0
            for to in adj[v] {
                if to == parent { continue }
                if tin[to] != -1 {
                    low[v] = min(low[v], tin[to])
                } else {
                    dfs(to, v)
                    low[v] = min(low[v], low[to])
                    if low[to] > tin[v] {
                        bridges.append((v, to))
                    }
                    if parent != -1 && low[to] >= tin[v] {
                        isCut[v] = true
                    }
                    children += 1
                }
            }
            if parent == -1 && children > 1 {
                isCut[v] = true
            }
        }
        if n > 0 {
            for v in 0..<n where tin[v] == -1 {
                dfs(v, -1)
            }
        }
        let points = (0..<n).filter { isCut[$0] }
        return ArticulationResult(points: points, bridges: bridges)
    }
}
