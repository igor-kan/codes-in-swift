public enum LongestIncreasingSubsequence {
    public static func length(_ values: [Int]) -> Int {
        if values.isEmpty { return 0 }
        var tails = [Int]()
        for v in values {
            var lo = 0
            var hi = tails.count
            while lo < hi {
                let mid = (lo + hi) / 2
                if tails[mid] < v { lo = mid + 1 } else { hi = mid }
            }
            if lo == tails.count {
                tails.append(v)
            } else {
                tails[lo] = v
            }
        }
        return tails.count
    }

    public static func isStrictlyIncreasing(_ values: [Int]) -> Bool {
        if values.count < 2 { return true }
        for i in 1..<values.count where values[i] <= values[i - 1] {
            return false
        }
        return true
    }
}
