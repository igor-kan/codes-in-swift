public final class TrieNodeD63 {
    public var children: [Character: TrieNodeD63] = [:]
    public var terminal: Int = 0
    public init() {}
}

public final class WordTrie {
    private let root = TrieNodeD63()

    public init() {}

    public func insert(_ word: String) {
        var node = root
        for ch in word {
            if let next = node.children[ch] {
                node = next
            } else {
                let next = TrieNodeD63()
                node.children[ch] = next
                node = next
            }
        }
        node.terminal += 1
    }

    public func count(of word: String) -> Int {
        guard let node = find(word) else { return 0 }
        return node.terminal
    }

    public func words(withPrefix prefix: String) -> Int {
        guard let node = find(prefix) else { return 0 }
        var total = 0
        var stack: [TrieNodeD63] = [node]
        while let current = stack.popLast() {
            total += current.terminal
            for (_, child) in current.children {
                stack.append(child)
            }
        }
        return total
    }

    private func find(_ text: String) -> TrieNodeD63? {
        var node = root
        for ch in text {
            guard let next = node.children[ch] else { return nil }
            node = next
        }
        return node
    }
}
