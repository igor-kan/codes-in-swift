public struct Span: Sendable, Equatable {
    public let lo: Int
    public let hi: Int
    public init(_ lo: Int, _ hi: Int) { self.lo = lo; self.hi = hi }
}

public struct SpanMerger: Sendable, TaggedAlgorithm {
    public init() {}
    public func merge(_ spans: [Span]) -> [Span] {
        guard !spans.isEmpty else { return [] }
        let sorted = spans.sorted { ($0.lo, $0.hi) < ($1.lo, $1.hi) }
        var out: [Span] = [sorted[0]]
        for s in sorted.dropFirst() {
            let last = out[out.count - 1]
            if s.lo <= last.hi {
                out[out.count - 1] = Span(last.lo, max(last.hi, s.hi))
            } else {
                out.append(s)
            }
        }
        return out
    }
}
