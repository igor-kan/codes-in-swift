public enum ExtendedGcd {
    public static func gcd(_ a: Int, _ b: Int) -> Int {
        var x = abs(a)
        var y = abs(b)
        while y != 0 {
            let t = x % y
            x = y
            y = t
        }
        return x
    }

    public static func bezout(_ a: Int, _ b: Int) -> (g: Int, x: Int, y: Int) {
        if b == 0 {
            return (abs(a), a < 0 ? -1 : 1, 0)
        }
        let (g, x1, y1) = bezout(b, a % b)
        return (g, y1, x1 - (a / b) * y1)
    }
}
