public enum Quickselect {
    public static func kthSmallest(_ values: [Int], _ k: Int) -> Int? {
        let n = values.count
        guard n > 0, k >= 1, k <= n else { return nil }
        var arr = values
        var lo = 0
        var hi = n - 1
        let target = k - 1
        while lo <= hi {
            let p = partition(&arr, lo, hi)
            if p == target { return arr[p] }
            if p < target { lo = p + 1 } else { hi = p - 1 }
        }
        return nil
    }

    private static func partition(_ arr: inout [Int], _ lo: Int, _ hi: Int) -> Int {
        let pivot = arr[hi]
        var i = lo
        for j in lo..<hi where arr[j] < pivot {
            arr.swapAt(i, j)
            i += 1
        }
        arr.swapAt(i, hi)
        return i
    }

    public static func median(_ values: [Int]) -> Int? {
        let n = values.count
        if n == 0 { return nil }
        return kthSmallest(values, (n + 1) / 2)
    }
}
