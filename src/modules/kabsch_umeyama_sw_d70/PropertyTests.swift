@main
struct PropRunner_kabsch_umeyama_sw_d70 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let srcp = [(1.0, 2.0), (3.0, -1.0), (-2.0, 0.5), (4.0, 4.0)]
        let idf = SimilarityFit.fit(src: srcp, dst: srcp)
        assert(abs(idf.scale - 1.0) < 1e-9 && abs(idf.angle) < 1e-9)
        let moved = srcp.map { ($0.0 + 5.0, $0.1 - 3.0) }
        let tr = SimilarityFit.fit(src: srcp, dst: moved)
        assert(abs(tr.tx - 5.0) < 1e-9 && abs(tr.ty + 3.0) < 1e-9)
        print("kabsch_umeyama_sw_d70 prop ok")
    }
}
