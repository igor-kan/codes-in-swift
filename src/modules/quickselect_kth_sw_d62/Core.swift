public enum QuickSelect {
    public static func kthSmallest(_ values: [Int], _ k: Int) -> Int? {
        guard !values.isEmpty, k >= 0, k < values.count else { return nil }
        var a = values
        var lo = 0
        var hi = a.count - 1
        while lo < hi {
            let pivot = partition(&a, lo, hi)
            if pivot == k { return a[k] }
            if pivot < k {
                lo = pivot + 1
            } else {
                hi = pivot - 1
            }
        }
        return a[k]
    }

    private static func partition(_ a: inout [Int], _ lo: Int, _ hi: Int) -> Int {
        let pivot = a[hi]
        var store = lo
        for j in lo..<hi {
            if a[j] < pivot {
                a.swapAt(store, j)
                store += 1
            }
        }
        a.swapAt(store, hi)
        return store
    }
}
