public enum JaroWinkler {
    public static func jaro(_ first: String, _ second: String) -> Double {
        let a = Array(first)
        let b = Array(second)
        if a.isEmpty && b.isEmpty { return 1.0 }
        if a.isEmpty || b.isEmpty { return 0.0 }
        let window = max(0, max(a.count, b.count) / 2 - 1)
        var matchedA = [Bool](repeating: false, count: a.count)
        var matchedB = [Bool](repeating: false, count: b.count)
        var matches = 0
        for i in 0..<a.count {
            let low = max(0, i - window)
            let high = min(b.count - 1, i + window)
            if low > high { continue }
            for j in low...high where !matchedB[j] && a[i] == b[j] {
                matchedA[i] = true
                matchedB[j] = true
                matches += 1
                break
            }
        }
        if matches == 0 { return 0.0 }
        var transpositions = 0
        var pointer = 0
        for i in 0..<a.count where matchedA[i] {
            while !matchedB[pointer] { pointer += 1 }
            if a[i] != b[pointer] { transpositions += 1 }
            pointer += 1
        }
        let m = Double(matches)
        let t = Double(transpositions) / 2.0
        return (m / Double(a.count) + m / Double(b.count) + (m - t) / m) / 3.0
    }

    public static func winkler(_ first: String, _ second: String, scaling: Double = 0.1) -> Double {
        let base = jaro(first, second)
        let a = Array(first)
        let b = Array(second)
        var prefix = 0
        while prefix < 4 && prefix < a.count && prefix < b.count && a[prefix] == b[prefix] {
            prefix += 1
        }
        return base + Double(prefix) * scaling * (1.0 - base)
    }
}
