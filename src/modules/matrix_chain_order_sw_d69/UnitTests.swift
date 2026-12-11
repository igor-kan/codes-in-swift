@main
struct UnitRunner_matrix_chain_order_sw_d69 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(MatrixChain.minMultiplications([10, 30, 5, 60]) == 4500)
        assert(MatrixChain.minMultiplications([40, 20, 30, 10, 30]) == 26000)
        assert(MatrixChain.minMultiplications([5, 10]) == 0)
        assert(MatrixChain.minMultiplications([2, 3, 4]) == 24)
        try verifyInvariant(true, "ok")
        print("matrix_chain_order_sw_d69 unit ok")
    }
}
