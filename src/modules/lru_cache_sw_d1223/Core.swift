public struct LruCache<V: Sendable>: Sendable, TaggedAlgorithm {
    struct Node: Sendable { var key: Int; var val: V; var prev: Int?; var next: Int? }
    private let cap: Int
    private var map: [Int: Int] = [:]
    private var nodes: [Node] = []
    private var head: Int?
    private var tail: Int?
    public init(capacity: Int) { self.cap = max(1, capacity) }
    private mutating func detach(_ id: Int) {
        let p = nodes[id].prev, n = nodes[id].next
        if let pi = p { nodes[pi].next = n } else { head = n }
        if let ni = n { nodes[ni].prev = p } else { tail = p }
        nodes[id].prev = nil; nodes[id].next = nil
    }
    private mutating func pushFront(_ id: Int) {
        nodes[id].prev = nil; nodes[id].next = head
        if let h = head { nodes[h].prev = id } else { tail = id }
        head = id
    }
    public mutating func get(_ key: Int) -> V? {
        guard let id = map[key] else { return nil }
        detach(id); pushFront(id); return nodes[id].val
    }
    public mutating func put(_ key: Int, _ val: V) {
        if let id = map[key] { nodes[id].val = val; detach(id); pushFront(id); return }
        if map.count >= cap, let tid = tail {
            let oldKey = nodes[tid].key
            detach(tid); map.removeValue(forKey: oldKey)
            nodes[tid].key = key; nodes[tid].val = val
            pushFront(tid); map[key] = tid; return
        }
        let id = nodes.count
        nodes.append(Node(key: key, val: val, prev: nil, next: nil))
        pushFront(id); map[key] = id
    }
}
