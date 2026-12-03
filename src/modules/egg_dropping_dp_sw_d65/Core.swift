public enum EggDrop {
    public static func minTrials(eggs: Int, floors: Int) -> Int {
        if floors <= 0 { return 0 }
        if eggs <= 0 { return Int.max / 4 }
        let usable = min(eggs, floors)
        var dp = Array(repeating: [Int](repeating: 0, count: floors + 1), count: usable + 1)
        for f in 1...floors { dp[1][f] = f }
        if usable >= 2 {
            for e in 2...usable {
                for f in 1...floors {
                    var best = Int.max / 4
                    for x in 1...f {
                        let broken = dp[e - 1][x - 1]
                        let safe = dp[e][f - x]
                        best = min(best, 1 + max(broken, safe))
                    }
                    dp[e][f] = best
                }
            }
        }
        return dp[usable][floors]
    }
}
