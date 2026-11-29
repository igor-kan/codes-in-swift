public enum MeetInMiddle {
    public static func hasSubsetSum(_ values: [Int], target: Int) -> Bool {
        let n = values.count
        let half = n / 2
        let left = subsetSums(Array(values[0..<half]))
        let right = subsetSums(Array(values[half..<n])).sorted()
        for s in left where binaryContains(right, target - s) {
            return true
        }
        return false
    }

    public static func countSubsets(_ values: [Int], target: Int) -> Int {
        let n = values.count
        let half = n / 2
        let left = subsetSums(Array(values[0..<half]))
        let right = subsetSums(Array(values[half..<n]))
        var freq: [Int: Int] = [:]
        for s in right {
            freq[s, default: 0] += 1
        }
        var count = 0
        for s in left {
            count += freq[target - s] ?? 0
        }
        return count
    }

    private static func subsetSums(_ values: [Int]) -> [Int] {
        var sums = [0]
        for v in values {
            let current = sums
            for s in current {
                sums.append(s + v)
            }
        }
        return sums
    }

    private static func binaryContains(_ sorted: [Int], _ target: Int) -> Bool {
        var lo = 0
        var hi = sorted.count - 1
        while lo <= hi {
            let mid = (lo + hi) / 2
            if sorted[mid] == target { return true }
            if sorted[mid] < target { lo = mid + 1 } else { hi = mid - 1 }
        }
        return false
    }
}
