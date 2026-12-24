public struct Manacher: Sendable, TaggedAlgorithm {
    public init() {}
    public func longestLength(_ text: String) -> Int {
        let s = Array(text.utf8)
        let n = s.count
        if n == 0 { return 0 }
        var d1 = Array(repeating: 0, count: n), d2 = Array(repeating: 0, count: n)
        var l = 0, r = -1, best = 1
        for i in 0..<n {
            var k = i > r ? 1 : min(d1[l + r - i], r - i + 1)
            while i - k >= 0 && i + k < n && s[i - k] == s[i + k] { k += 1 }
            d1[i] = k; k -= 1; best = max(best, 2 * d1[i] - 1)
            if i + k > r { l = i - k; r = i + k }
        }
        l = 0; r = -1
        for i in 0..<n {
            var k = i > r ? 0 : min(d2[l + r - i + 1], r - i + 1)
            while i - k - 1 >= 0 && i + k < n && s[i - k - 1] == s[i + k] { k += 1 }
            d2[i] = k; k -= 1; best = max(best, 2 * d2[i])
            if i + k > r { l = i - k - 1; r = i + k }
        }
        return best
    }
}
