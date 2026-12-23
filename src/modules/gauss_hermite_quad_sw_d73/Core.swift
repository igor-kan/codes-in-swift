public enum GaussHermite {
    private static let root = 1.5.squareRoot()
    private static let piRoot = Double.pi.squareRoot()
    private static let w0 = piRoot / 6.0
    private static let w1 = 2.0 * piRoot / 3.0

    public static func integrate(_ f: (Double) -> Double) -> Double {
        w0 * f(-root) + w1 * f(0.0) + w0 * f(root)
    }

    public static func nodes() -> [Double] {
        [-root, 0.0, root]
    }

    public static func weights() -> [Double] {
        [w0, w1, w0]
    }
}
