public enum Levenshtein {
    public static func distance(_ a: String, _ b: String) -> Int {
        let lhs = Array(a)
        let rhs = Array(b)
        if lhs.isEmpty { return rhs.count }
        if rhs.isEmpty { return lhs.count }
        var prev = Array(0...rhs.count)
        var cur = [Int](repeating: 0, count: rhs.count + 1)
        for i in 1...lhs.count {
            cur[0] = i
            for j in 1...rhs.count {
                let cost = lhs[i - 1] == rhs[j - 1] ? 0 : 1
                cur[j] = min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost)
            }
            prev = cur
        }
        return prev[rhs.count]
    }

    public static func atMost(_ a: String, _ b: String, bound: Int) -> Bool {
        return distance(a, b) <= bound
    }
}
