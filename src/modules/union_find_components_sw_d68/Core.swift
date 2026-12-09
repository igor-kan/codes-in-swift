public struct DisjointSet: Sendable {
    private var parent: [Int]
    private var rank: [Int]
    public private(set) var components: Int

    public init(count: Int) {
        self.parent = Array(0..<count)
        self.rank = [Int](repeating: 0, count: count)
        self.components = count
    }

    public mutating func find(_ x: Int) -> Int {
        var root = x
        while parent[root] != root { root = parent[root] }
        var cur = x
        while parent[cur] != cur {
            let next = parent[cur]
            parent[cur] = root
            cur = next
        }
        return root
    }

    @discardableResult
    public mutating func union(_ a: Int, _ b: Int) -> Bool {
        let ra = find(a)
        let rb = find(b)
        if ra == rb { return false }
        if rank[ra] < rank[rb] {
            parent[ra] = rb
        } else if rank[ra] > rank[rb] {
            parent[rb] = ra
        } else {
            parent[rb] = ra
            rank[ra] += 1
        }
        components -= 1
        return true
    }

    public mutating func connected(_ a: Int, _ b: Int) -> Bool {
        return find(a) == find(b)
    }
}

public enum UnionFindComponents {
    public static func count(_ n: Int, _ edges: [(Int, Int)]) -> Int {
        var ds = DisjointSet(count: n)
        for (a, b) in edges { ds.union(a, b) }
        return ds.components
    }
}
