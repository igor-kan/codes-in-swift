public struct LisOutcome: Sendable {
    public let length: Int
    public let sequence: [Int]
    public init(length: Int, sequence: [Int]) {
        self.length = length
        self.sequence = sequence
    }
}

public enum LongestIncreasing {
    public static func solve(_ values: [Int]) -> LisOutcome {
        if values.isEmpty {
            return LisOutcome(length: 0, sequence: [])
        }
        var tails = [Int]()
        var tailIndex = [Int]()
        var parent = [Int](repeating: -1, count: values.count)
        for (i, value) in values.enumerated() {
            var lo = 0
            var hi = tails.count
            while lo < hi {
                let mid = (lo + hi) / 2
                if tails[mid] < value {
                    lo = mid + 1
                } else {
                    hi = mid
                }
            }
            if lo > 0 {
                parent[i] = tailIndex[lo - 1]
            }
            if lo == tails.count {
                tails.append(value)
                tailIndex.append(i)
            } else {
                tails[lo] = value
                tailIndex[lo] = i
            }
        }
        var sequence: [Int] = []
        var cursor = tailIndex.last ?? -1
        while cursor != -1 {
            sequence.append(values[cursor])
            cursor = parent[cursor]
        }
        return LisOutcome(length: tails.count, sequence: sequence.reversed())
    }
}
