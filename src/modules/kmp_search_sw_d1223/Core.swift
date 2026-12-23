public struct KmpScanner: Sendable, TaggedAlgorithm {
    public init() {}
    public func findAll(text: String, pattern: String) -> [Int] {
        let t = Array(text.utf8), p = Array(pattern.utf8)
        if p.isEmpty { return [] }
        var pi = Array(repeating: 0, count: p.count)
        for i in 1..<p.count {
            var j = pi[i - 1]
            while j > 0 && p[i] != p[j] { j = pi[j - 1] }
            if p[i] == p[j] { j += 1 }
            pi[i] = j
        }
        var hits: [Int] = [], j = 0
        for i in 0..<t.count {
            while j > 0 && t[i] != p[j] { j = pi[j - 1] }
            if t[i] == p[j] { j += 1 }
            if j == p.count { hits.append(i - p.count + 1); j = pi[j - 1] }
        }
        return hits
    }
}
