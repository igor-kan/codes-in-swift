public enum TernarySearch {
    public static func maximumIndex(_ values: [Double]) -> Int {
        let n = values.count
        if n == 0 { return -1 }
        var lo = 0
        var hi = n - 1
        while hi - lo > 2 {
            let third = (hi - lo) / 3
            let m1 = lo + third
            let m2 = hi - third
            if values[m1] < values[m2] {
                lo = m1 + 1
            } else {
                hi = m2 - 1
            }
        }
        var best = lo
        for i in lo...hi where values[i] > values[best] {
            best = i
        }
        return best
    }
    public static func maximumValue(_ values: [Double]) -> Double {
        let idx = maximumIndex(values)
        return idx >= 0 ? values[idx] : -Double.infinity
    }
}
