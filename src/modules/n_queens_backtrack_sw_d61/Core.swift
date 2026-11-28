public enum NQueens {
    public static func countSolutions(_ n: Int) -> Int {
        if n <= 0 { return n == 0 ? 1 : 0 }
        if n > 30 { return -1 }
        let full = (1 << n) - 1
        var count = 0
        func place(_ columns: Int, _ diagLeft: Int, _ diagRight: Int) {
            if columns == full {
                count += 1
                return
            }
            var available = full & ~(columns | diagLeft | diagRight)
            while available != 0 {
                let bit = available & -available
                available ^= bit
                place(columns | bit, (diagLeft | bit) << 1, (diagRight | bit) >> 1)
            }
        }
        place(0, 0, 0)
        return count
    }
}
