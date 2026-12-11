public enum EggDrop {
    public static func minTrials(eggs: Int, floors: Int) -> Int {
        guard floors > 0 else { return 0 }
        guard eggs > 0 else { return Int.max }
        let usable = min(eggs, floors)
        var dp = Array(repeating: [Int](repeating: 0, count: usable + 1), count: floors + 1)
        var trials = 0
        while dp[trials][usable] < floors {
            trials += 1
            for e in 1...usable {
                dp[trials][e] = dp[trials - 1][e - 1] + dp[trials - 1][e] + 1
            }
        }
        return trials
    }
}
