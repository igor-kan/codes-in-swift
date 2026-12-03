public final class BlossomMatcher {
    private let n: Int
    private var adj: [[Int]]
    private var match: [Int]
    private var parent: [Int]
    private var base: [Int]
    private var used: [Bool]
    private var blossom: [Bool]

    public init(n: Int) {
        self.n = n
        self.adj = Array(repeating: [], count: n)
        self.match = Array(repeating: -1, count: n)
        self.parent = Array(repeating: -1, count: n)
        self.base = Array(0..<n)
        self.used = Array(repeating: false, count: n)
        self.blossom = Array(repeating: false, count: n)
    }

    public func addEdge(_ u: Int, _ v: Int) {
        guard u >= 0, u < n, v >= 0, v < n, u != v else { return }
        adj[u].append(v)
        adj[v].append(u)
    }

    private func lca(_ a0: Int, _ b0: Int) -> Int {
        var a = a0
        var b = b0
        var seen = [Bool](repeating: false, count: n)
        while true {
            a = base[a]
            seen[a] = true
            if match[a] == -1 { break }
            a = parent[match[a]]
        }
        while true {
            b = base[b]
            if seen[b] { return b }
            b = parent[match[b]]
        }
    }

    private func markPath(_ v0: Int, _ b: Int, _ child0: Int) {
        var v = v0
        var child = child0
        while base[v] != b {
            blossom[base[v]] = true
            blossom[base[match[v]]] = true
            parent[v] = child
            child = match[v]
            v = parent[match[v]]
        }
    }

    private func findPath(_ root: Int) -> Int {
        used = [Bool](repeating: false, count: n)
        parent = [Int](repeating: -1, count: n)
        for i in 0..<n { base[i] = i }
        used[root] = true
        var queue = [root]
        var head = 0
        while head < queue.count {
            let v = queue[head]
            head += 1
            for to in adj[v] {
                if base[v] == base[to] || match[v] == to { continue }
                if to == root || (match[to] != -1 && parent[match[to]] != -1) {
                    let cur = lca(v, to)
                    blossom = [Bool](repeating: false, count: n)
                    markPath(v, cur, to)
                    markPath(to, cur, v)
                    for i in 0..<n where blossom[base[i]] {
                        base[i] = cur
                        if !used[i] {
                            used[i] = true
                            queue.append(i)
                        }
                    }
                } else if parent[to] == -1 {
                    parent[to] = v
                    if match[to] == -1 {
                        var current = to
                        while current != -1 {
                            let prev = parent[current]
                            let next = prev == -1 ? -1 : match[prev]
                            if prev != -1 {
                                match[current] = prev
                                match[prev] = current
                            }
                            current = next
                        }
                        return to
                    } else {
                        used[match[to]] = true
                        queue.append(match[to])
                    }
                }
            }
        }
        return -1
    }

    public func maximumMatching() -> Int {
        var size = 0
        for v in 0..<n where match[v] == -1 {
            if findPath(v) != -1 { size += 1 }
        }
        return size
    }

    public func matchingPairs() -> [(Int, Int)] {
        var out: [(Int, Int)] = []
        for u in 0..<n where match[u] != -1 && u < match[u] {
            out.append((u, match[u]))
        }
        return out
    }
}
