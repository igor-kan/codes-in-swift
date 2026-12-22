public enum RussianPeasant {
    public static func multiply(_ a: Int, _ b: Int) -> Int {
        var left = a.magnitude
        var right = b.magnitude
        var acc: UInt = 0
        while left > 0 {
            if left & 1 == 1 {
                acc &+= right
            }
            left >>= 1
            right <<= 1
        }
        let value = Int(acc)
        return (a < 0) != (b < 0) ? -value : value
    }
}
