public enum StableMarriage {
    public static func match(menPrefs: [[Int]], womenPrefs: [[Int]]) -> [Int] {
        let n = menPrefs.count
        if n == 0 { return [] }
        var rank = Array(repeating: [Int](repeating: 0, count: n), count: n)
        for w in 0..<n {
            for (r, m) in womenPrefs[w].enumerated() {
                rank[w][m] = r
            }
        }
        var next = [Int](repeating: 0, count: n)
        var womanPartner = [Int](repeating: -1, count: n)
        var manPartner = [Int](repeating: -1, count: n)
        var free = Array((0..<n).reversed())
        while let m = free.popLast() {
            let w = menPrefs[m][next[m]]
            next[m] += 1
            if womanPartner[w] == -1 {
                womanPartner[w] = m
                manPartner[m] = w
            } else {
                let current = womanPartner[w]
                if rank[w][m] < rank[w][current] {
                    womanPartner[w] = m
                    manPartner[m] = w
                    manPartner[current] = -1
                    free.append(current)
                } else {
                    free.append(m)
                }
            }
        }
        return manPartner
    }
}
