public struct Similarity2D: Sendable {
    public let scale: Double
    public let angle: Double
    public let tx: Double
    public let ty: Double

    public init(scale: Double, angle: Double, tx: Double, ty: Double) {
        self.scale = scale
        self.angle = angle
        self.tx = tx
        self.ty = ty
    }

    public func apply(_ p: (Double, Double)) -> (Double, Double) {
        let c = cos(angle)
        let s = sin(angle)
        return (scale * (c * p.0 - s * p.1) + tx, scale * (s * p.0 + c * p.1) + ty)
    }
}

public enum SimilarityFit {
    public static func fit(src: [(Double, Double)], dst: [(Double, Double)]) -> Similarity2D {
        precondition(src.count == dst.count && src.count >= 2)
        let cnt = Double(src.count)
        var msx = 0.0, msy = 0.0, mdx = 0.0, mdy = 0.0
        for i in 0..<src.count {
            msx += src[i].0; msy += src[i].1
            mdx += dst[i].0; mdy += dst[i].1
        }
        msx /= cnt; msy /= cnt; mdx /= cnt; mdy /= cnt
        var dot = 0.0
        var cross = 0.0
        var norm = 0.0
        for i in 0..<src.count {
            let x = src[i].0 - msx, y = src[i].1 - msy
            let u = dst[i].0 - mdx, v = dst[i].1 - mdy
            dot += x * u + y * v
            cross += x * v - y * u
            norm += x * x + y * y
        }
        let angle = atan2(-cross, dot)
        let numerator = (dot * dot + cross * cross).squareRoot()
        let scale = norm > 0 ? numerator / norm : 1.0
        let c = cos(angle)
        let s = sin(angle)
        let tx = mdx - scale * (c * msx - s * msy)
        let ty = mdy - scale * (s * msx + c * msy)
        return Similarity2D(scale: scale, angle: angle, tx: tx, ty: ty)
    }
}
