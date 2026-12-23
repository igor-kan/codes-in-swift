@main
struct PropRunner_sparse_csr_matvec_sw_d73 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let a = [[2.0, 0.0, 0.0, 1.0], [0.0, 0.0, 0.0, 0.0], [0.0, 3.0, 4.0, 0.0]]
        let sparse = SparseCsr(a)
        let x = [1.5, -2.0, 3.0, 4.0]
        guard let sx = sparse.matVec(x) else { assertionFailure("matVec"); return }
        for i in 0..<a.count {
            var ref = 0.0
            for j in 0..<x.count { ref += a[i][j] * x[j] }
            assert(abs(sx[i] - ref) < 1e-12)
        }
        assert(sparse.rowPtr[2] == sparse.rowPtr[1])
        let empty = SparseCsr([])
        assert(empty.rows == 0 && empty.vals.isEmpty)
        print("sparse_csr_matvec_sw_d73 prop ok")
    }
}
