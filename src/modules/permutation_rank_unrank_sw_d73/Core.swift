public enum PermutationRank {
    public static func rank(_ perm: [Int]) -> Int {
        let n = perm.count
        var r = 0
        for i in 0..<n {
            var smaller = 0
            if i + 1 < n {
                for j in (i + 1)..<n where perm[j] < perm[i] { smaller += 1 }
            }
            var fact = 1
            if n >= 2 && i <= n - 2 {
                for k in 2...(n - 1 - i) { fact *= k }
            }
            r += smaller * fact
        }
        return r
    }

    public static func unrank(n: Int, rank rankIn: Int) -> [Int]? {
        if n < 0 || rankIn < 0 { return nil }
        if n == 0 { return rankIn == 0 ? [] : nil }
        var total = 1
        for k in 2...n { total *= k }
        if rankIn >= total { return nil }
        var avail = Array(0..<n)
        var out = [Int]()
        var rem = rankIn
        var fact = total
        for i in 0..<n {
            fact /= (n - i)
            let idx = rem / fact
            out.append(avail.remove(at: idx))
            rem %= fact
        }
        return out
    }
}
