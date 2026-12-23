public enum SegmentedSieve {
    private static func basePrimes(limit: Int) -> [Int] {
        if limit < 2 { return [] }
        var mark = [Bool](repeating: false, count: limit + 1)
        var out = [Int]()
        for p in 2...limit {
            if !mark[p] {
                out.append(p)
                if p * p <= limit {
                    var mIdx = p * p
                    while mIdx <= limit {
                        mark[mIdx] = true
                        mIdx += p
                    }
                }
            }
        }
        return out
    }

    public static func primes(low lowIn: Int, high highIn: Int) -> [Int] {
        if highIn < lowIn { return [] }
        let low = max(lowIn, 2)
        if low > highIn { return [] }
        let limit = Int(Double(highIn).squareRoot())
        let base = basePrimes(limit: limit)
        let size = highIn - low + 1
        var composite = [Bool](repeating: false, count: size)
        for p in base {
            let start = max(p * p, ((low + p - 1) / p) * p)
            var v = start
            while v <= highIn {
                composite[v - low] = true
                v += p
            }
        }
        var out = [Int]()
        for i in 0..<size where !composite[i] { out.append(low + i) }
        return out
    }
}
