public struct LisFinder: Sendable, TaggedAlgorithm {
    public init() {}
    public func length(_ nums: [Int]) -> Int {
        var tails: [Int] = []
        for x in nums {
            var lo = 0, hi = tails.count
            while lo < hi {
                let mid = (lo + hi) >> 1
                if tails[mid] < x { lo = mid + 1 } else { hi = mid }
            }
            if lo == tails.count { tails.append(x) } else { tails[lo] = x }
        }
        return tails.count
    }
}
