public final class HuffNode: @unchecked Sendable {
    public let weight: Int
    public let symbol: Character?
    public let left: HuffNode?
    public let right: HuffNode?
    public init(weight: Int, symbol: Character?, left: HuffNode?, right: HuffNode?) {
        self.weight = weight
        self.symbol = symbol
        self.left = left
        self.right = right
    }
}

public struct HuffmanCodec: Sendable {
    public struct Entry: Sendable, Equatable {
        public let symbol: Character
        public let code: String
        public init(symbol: Character, code: String) {
            self.symbol = symbol
            self.code = code
        }
    }

    public static func codeTable(_ text: String) -> [Entry] {
        let freq = Dictionary(grouping: text, by: { $0 }).mapValues { $0.count }
        guard !freq.isEmpty else { return [] }
        var nodes: [HuffNode] = freq.map { HuffNode(weight: $0.value, symbol: $0.key, left: nil, right: nil) }
        if nodes.count == 1 {
            return [Entry(symbol: nodes[0].symbol!, code: "0")]
        }
        while nodes.count > 1 {
            nodes.sort { $0.weight < $1.weight }
            let first = nodes.removeFirst()
            let second = nodes.removeFirst()
            nodes.append(HuffNode(weight: first.weight + second.weight, symbol: nil, left: first, right: second))
        }
        var table: [Entry] = []
        func walk(_ node: HuffNode, _ prefix: String) {
            if let s = node.symbol {
                table.append(Entry(symbol: s, code: prefix.isEmpty ? "0" : prefix))
                return
            }
            if let l = node.left { walk(l, prefix + "0") }
            if let r = node.right { walk(r, prefix + "1") }
        }
        walk(nodes[0], "")
        return table.sorted { $0.symbol < $1.symbol }
    }

    public static func encode(_ text: String) -> (bits: String, table: [Entry]) {
        let table = codeTable(text)
        let lookup = Dictionary(uniqueKeysWithValues: table.map { ($0.symbol, $0.code) })
        let bits = text.map { lookup[$0] ?? "" }.joined()
        return (bits, table)
    }

    public static func decode(_ bits: String, table: [Entry]) -> String {
        guard !bits.isEmpty && !table.isEmpty else { return "" }
        var reverse: [String: Character] = [:]
        for entry in table { reverse[entry.code] = entry.symbol }
        var out = String()
        var buffer = ""
        for ch in bits {
            buffer.append(ch)
            if let symbol = reverse[buffer] {
                out.append(symbol)
                buffer = ""
            }
        }
        return out
    }
}
