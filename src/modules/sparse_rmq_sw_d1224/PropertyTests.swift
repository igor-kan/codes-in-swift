@main
struct PropRunner_sparse_rmq_sw_d1224 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let rmq = SparseRmq([9, 4, 7, 2, 8])
        try verifyInvariant(rmq.query(0, 4) == 2 && rmq.query(0, 2) == 4, "rmq span mismatch")
        print("sparse_rmq_sw_d1224 prop ok")
    }
}
