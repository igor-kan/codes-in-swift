public struct KadaneResult: Sendable, Equatable {
    public let best: Int
    public let start: Int
    public let end: Int
    public init(best: Int, start: Int, end: Int) {
        self.best = best
        self.start = start
        self.end = end
    }
}

public enum Kadane {
    public static func maxSubarray(_ values: [Int]) -> KadaneResult {
        guard !values.isEmpty else { return KadaneResult(best: 0, start: 0, end: 0) }
        var best = values[0]
        var current = values[0]
        var bestStart = 0, bestEnd = 0, curStart = 0
        for i in 1..<values.count {
            if current < 0 {
                current = values[i]
                curStart = i
            } else {
                current += values[i]
            }
            if current > best {
                best = current
                bestStart = curStart
                bestEnd = i
            }
        }
        return KadaneResult(best: best, start: bestStart, end: bestEnd)
    }

    public static func maxSum(_ values: [Int]) -> Int {
        return maxSubarray(values).best
    }
}
