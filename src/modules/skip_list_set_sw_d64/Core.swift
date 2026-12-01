public final class SkipNodeD64 {
    public let value: Int
    public var next: [SkipNodeD64?]
    public init(value: Int, levels: Int) {
        self.value = value
        self.next = Array(repeating: nil, count: levels)
    }
}

public final class SkipSet {
    private let levels: Int
    private let head: SkipNodeD64
    private var state: UInt64 = 0x9e3779b97f4a7c15
    public private(set) var count: Int = 0

    public init(levels: Int = 8) {
        self.levels = max(1, levels)
        self.head = SkipNodeD64(value: Int.min, levels: self.levels)
    }

    private func randomLevel() -> Int {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        var level = 1
        var bits = state
        while (bits & 1) == 1 && level < levels {
            level += 1
            bits >>= 1
        }
        return level
    }

    public func contains(_ value: Int) -> Bool {
        var node = head
        for level in stride(from: levels - 1, through: 0, by: -1) {
            while let next = node.next[level], next.value < value {
                node = next
            }
        }
        guard let candidate = node.next[0] else { return false }
        return candidate.value == value
    }

    @discardableResult
    public func insert(_ value: Int) -> Bool {
        var update = [SkipNodeD64](repeating: head, count: levels)
        var node = head
        for level in stride(from: levels - 1, through: 0, by: -1) {
            while let next = node.next[level], next.value < value {
                node = next
            }
            update[level] = node
        }
        if let candidate = update[0].next[0], candidate.value == value {
            return false
        }
        let top = randomLevel()
        let fresh = SkipNodeD64(value: value, levels: levels)
        for level in 0..<top {
            fresh.next[level] = update[level].next[level]
            update[level].next[level] = fresh
        }
        count += 1
        return true
    }

    @discardableResult
    public func remove(_ value: Int) -> Bool {
        var update = [SkipNodeD64](repeating: head, count: levels)
        var node = head
        for level in stride(from: levels - 1, through: 0, by: -1) {
            while let next = node.next[level], next.value < value {
                node = next
            }
            update[level] = node
        }
        guard let target = update[0].next[0], target.value == value else { return false }
        for level in 0..<levels {
            guard update[level].next[level] === target else { break }
            update[level].next[level] = target.next[level]
        }
        count -= 1
        return true
    }

    public func orderedValues() -> [Int] {
        var out: [Int] = []
        var node = head.next[0]
        while let current = node {
            out.append(current.value)
            node = current.next[0]
        }
        return out
    }
}
