public enum Collatz {
    public static func sequenceLength(_ start: Int) -> Int {
        guard start >= 1 else { return 0 }
        var n = start
        var steps = 1
        while n != 1 {
            if n % 2 == 0 {
                n /= 2
            } else {
                n = 3 * n + 1
            }
            steps += 1
        }
        return steps
    }

    public static func steps(_ start: Int) -> Int {
        return sequenceLength(start) - (start >= 1 ? 1 : 0)
    }

    public static func longestBelow(_ limit: Int) -> Int {
        var best = 1
        var bestLen = 1
        if limit >= 2 {
            for start in 2...limit {
                let len = sequenceLength(start)
                if len > bestLen {
                    bestLen = len
                    best = start
                }
            }
        }
        return best
    }
}
