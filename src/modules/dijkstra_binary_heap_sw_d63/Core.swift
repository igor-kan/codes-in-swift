public struct DijkstraEdge: Sendable {
    public let to: Int
    public let weight: Int
    public init(to: Int, weight: Int) {
        self.to = to
        self.weight = weight
    }
}

public struct MinHeapD63 {
    private var storage: [(Int, Int)] = []

    public init() {}

    public var isEmpty: Bool { storage.isEmpty }

    public mutating func push(_ item: (Int, Int)) {
        storage.append(item)
        var i = storage.count - 1
        while i > 0 {
            let parent = (i - 1) / 2
            if storage[parent].0 <= storage[i].0 { break }
            storage.swapAt(parent, i)
            i = parent
        }
    }

    public mutating func pop() -> (Int, Int)? {
        guard !storage.isEmpty else { return nil }
        let top = storage[0]
        let last = storage.removeLast()
        if !storage.isEmpty {
            storage[0] = last
            var i = 0
            while true {
                let left = 2 * i + 1
                let right = left + 1
                var smallest = i
                if left < storage.count && storage[left].0 < storage[smallest].0 {
                    smallest = left
                }
                if right < storage.count && storage[right].0 < storage[smallest].0 {
                    smallest = right
                }
                if smallest == i { break }
                storage.swapAt(i, smallest)
                i = smallest
            }
        }
        return top
    }
}

public enum Dijkstra {
    public static func shortestPaths(adjacency: [[DijkstraEdge]], source: Int) -> [Int] {
        let n = adjacency.count
        let inf = Int.max / 4
        var dist = Array(repeating: inf, count: n)
        guard source >= 0 && source < n else { return dist }
        dist[source] = 0
        var heap = MinHeapD63()
        heap.push((0, source))
        while let top = heap.pop() {
            let (d, node) = top
            if d > dist[node] { continue }
            for edge in adjacency[node] {
                let candidate = d + edge.weight
                if candidate < dist[edge.to] {
                    dist[edge.to] = candidate
                    heap.push((candidate, edge.to))
                }
            }
        }
        return dist
    }
}
