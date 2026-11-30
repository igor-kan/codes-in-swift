public enum RotatedSearch {
    public static func index(of target: Int, in values: [Int]) -> Int? {
        var lo = 0
        var hi = values.count - 1
        while lo <= hi {
            let mid = lo + (hi - lo) / 2
            if values[mid] == target {
                return mid
            }
            if values[lo] <= values[mid] {
                if values[lo] <= target && target < values[mid] {
                    hi = mid - 1
                } else {
                    lo = mid + 1
                }
            } else {
                if values[mid] < target && target <= values[hi] {
                    lo = mid + 1
                } else {
                    hi = mid - 1
                }
            }
        }
        return nil
    }

    public static func minimum(_ values: [Int]) -> Int? {
        guard !values.isEmpty else { return nil }
        var lo = 0
        var hi = values.count - 1
        while lo < hi {
            let mid = lo + (hi - lo) / 2
            if values[mid] > values[hi] {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        return values[lo]
    }
}
