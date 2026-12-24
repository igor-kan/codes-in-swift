public struct ZMatcher: Sendable, TaggedAlgorithm {
    public init() {}
    public func computeZ(_ s: [UInt8]) -> [Int] {
        let n = s.count
        var z = Array(repeating: 0, count: n)
        var l = 0, r = 0
        if n < 2 { return z }
        for i in 1..<n {
            if i <= r { z[i] = min(r - i + 1, z[i - l]) }
            while i + z[i] < n && s[z[i]] == s[i + z[i]] { z[i] += 1 }
            if i + z[i] - 1 > r { l = i; r = i + z[i] - 1 }
        }
        return z
    }
    public func findAll(text: String, pattern: String) -> [Int] {
        let p = Array(pattern.utf8), t = Array(text.utf8)
        if p.isEmpty { return [] }
        let z = computeZ(p + [0] + t)
        let m = p.count
        return ((m + 1)..<z.count).compactMap { z[$0] == m ? ($0 - m - 1) : nil }
    }
}
