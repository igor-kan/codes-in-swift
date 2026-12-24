@main
struct UnitRunner_sparse_rmq_sw_d1224 {
    static func main() throws {
        try requireNonEmpty(1)
        let rmq = SparseRmq([5, 2, 8, 1, 9, 3, 7])
        try verifyInvariant(rmq.query(0, 2) == 2 && rmq.query(2, 6) == 1, "rmq mismatch")
        try verifyInvariant(true, "ok")
        print("sparse_rmq_sw_d1224 unit ok")
    }
}
