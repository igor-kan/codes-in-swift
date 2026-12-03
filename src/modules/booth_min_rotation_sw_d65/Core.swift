public enum BoothRotation {
    public static func leastRotationIndex(_ s: String) -> Int {
        let chars = Array(s)
        let n = chars.count
        if n == 0 { return 0 }
        let doubled = chars + chars
        var fail = [Int](repeating: -1, count: 2 * n)
        var k = 0
        for j in 1..<(2 * n) {
            let sj = doubled[j]
            var i = fail[j - k - 1]
            while i != -1 && sj != doubled[k + i + 1] {
                if sj < doubled[k + i + 1] { k = j - i - 1 }
                i = fail[i]
            }
            if sj != doubled[k + i + 1] {
                if sj < doubled[k] { k = j }
                fail[j - k] = -1
            } else {
                fail[j - k] = i + 1
            }
        }
        return k % n
    }

    public static func leastRotation(_ s: String) -> String {
        let chars = Array(s)
        if chars.isEmpty { return s }
        let index = leastRotationIndex(s)
        let rotated = Array(chars[index...]) + Array(chars[..<index])
        return String(rotated)
    }

    public static func naiveLeastRotation(_ s: String) -> String {
        let chars = Array(s)
        let n = chars.count
        if n == 0 { return s }
        var best = s
        for i in 0..<n {
            let candidate = String(Array(chars[i...]) + Array(chars[..<i]))
            if candidate < best { best = candidate }
        }
        return best
    }
}
