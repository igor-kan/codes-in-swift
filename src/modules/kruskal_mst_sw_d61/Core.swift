public struct KruskalMST: Sendable {
    public static func totalWeight(vertices: Int, edges: [(u: Int, v: Int, w: Int)]) -> (weight: Int, used: Int) {
        var parent = Array(0..<vertices)
        func find(_ start: Int) -> Int {
            var x = start
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }
        let ordered = edges.sorted { $0.w < $1.w }
        var weight = 0
        var used = 0
        for e in ordered {
            let ru = find(e.u)
            let rv = find(e.v)
            if ru != rv {
                parent[ru] = rv
                weight += e.w
                used += 1
            }
        }
        return (weight, used)
    }
}
