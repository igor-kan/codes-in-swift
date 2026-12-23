@main
struct UnitRunner_sparse_csr_matvec_sw_d73 {
    static func main() throws {
        try requireNonEmpty(1)
        let dense = [[1.0, 0.0, 2.0], [0.0, 0.0, 3.0], [4.0, 5.0, 0.0]]
        let m = SparseCsr(dense)
        assert(m.rowPtr == [0, 2, 3, 5])
        assert(m.colIdx == [0, 2, 2, 0, 1])
        guard let y = m.matVec([2.0, 3.0, 4.0]) else { assertionFailure("matVec"); return }
        assert(abs(y[0] - 10.0) < 1e-12)
        assert(abs(y[1] - 12.0) < 1e-12)
        assert(abs(y[2] - 23.0) < 1e-12)
        assert(m.matVec([1.0]) == nil)
        try verifyInvariant(true, "ok")
        print("sparse_csr_matvec_sw_d73 unit ok")
    }
}
