public enum PolySimplify {
    public static func simplify(_ pts: [(Double, Double)], epsilon: Double) -> [(Double, Double)] {
        guard pts.count > 2 && epsilon > 0 else { return pts }
        var keep = [Bool](repeating: false, count: pts.count)
        keep[0] = true
        keep[pts.count - 1] = true
        var stack: [(Int, Int)] = [(0, pts.count - 1)]
        while let seg = stack.popLast() {
            let lo = seg.0
            let hi = seg.1
            var maxDist = 0.0
            var idx = -1
            var i = lo + 1
            while i < hi {
                let d = perpendicularDistance(pts[i], pts[lo], pts[hi])
                if d > maxDist {
                    maxDist = d
                    idx = i
                }
                i += 1
            }
            if maxDist > epsilon && idx > lo {
                keep[idx] = true
                stack.append((lo, idx))
                stack.append((idx, hi))
            }
        }
        var out = [(Double, Double)]()
        for i in 0..<pts.count where keep[i] { out.append(pts[i]) }
        return out
    }

    public static func perpendicularDistance(_ p: (Double, Double),
                                             _ a: (Double, Double),
                                             _ b: (Double, Double)) -> Double {
        let dx = b.0 - a.0
        let dy = b.1 - a.1
        let len = (dx * dx + dy * dy).squareRoot()
        if len < 1e-15 {
            return ((p.0 - a.0) * (p.0 - a.0) + (p.1 - a.1) * (p.1 - a.1)).squareRoot()
        }
        return abs(dy * (p.0 - a.0) - dx * (p.1 - a.1)) / len
    }
}
