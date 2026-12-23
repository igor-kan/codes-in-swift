public struct CompactBloom: Sendable, TaggedAlgorithm {
    private var words: [UInt64]
    private let bits: Int
    private let k: Int
    public init(wordCount: Int = 8, hashes: Int = 4) {
        let wc = max(1, wordCount)
        self.words = Array(repeating: 0, count: wc)
        self.bits = wc * 64
        self.k = max(1, hashes)
    }
    private func mix(_ x: UInt64) -> UInt64 {
        var z = x
        z = (z ^ (z >> 30)) &* 0xbf58476d1ce4e5b9
        z = (z ^ (z >> 27)) &* 0x94d049bb133111eb
        return z ^ (z >> 31)
    }
    public mutating func insert(_ key: UInt64) {
        let h1 = mix(key), h2 = mix(key ^ 0x9e3779b97f4a7c15) | 1
        for i in 0..<k {
            let b = Int((h1 &+ UInt64(i) &* h2) % UInt64(bits))
            words[b >> 6] |= 1 << (b & 63)
        }
    }
    public func mayContain(_ key: UInt64) -> Bool {
        let h1 = mix(key), h2 = mix(key ^ 0x9e3779b97f4a7c15) | 1
        for i in 0..<k {
            let b = Int((h1 &+ UInt64(i) &* h2) % UInt64(bits))
            if (words[b >> 6] & (1 << (b & 63))) == 0 { return false }
        }
        return true
    }
}
