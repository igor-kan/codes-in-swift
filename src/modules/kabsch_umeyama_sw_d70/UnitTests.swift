@main
struct UnitRunner_kabsch_umeyama_sw_d70 {
    static func main() throws {
        try requireNonEmpty(1)
        let c = cos(0.5)
        let s = sin(0.5)
        let src = [(0.0, 0.0), (1.0, 0.0), (0.0, 1.0), (2.0, 3.0)]
        var dst = [(Double, Double)]()
        for p in src {
            dst.append((2.0 * (c * p.0 - s * p.1) + 1.0, 2.0 * (s * p.0 + c * p.1) - 2.0))
        }
        let fit = SimilarityFit.fit(src: src, dst: dst)
        assert(abs(fit.scale - 2.0) < 1e-9)
        assert(abs(fit.angle - 0.5) < 1e-9)
        for i in 0..<src.count {
            let q = fit.apply(src[i])
            assert(abs(q.0 - dst[i].0) < 1e-9 && abs(q.1 - dst[i].1) < 1e-9)
        }
        try verifyInvariant(true, "ok")
        print("kabsch_umeyama_sw_d70 unit ok")
    }
}
