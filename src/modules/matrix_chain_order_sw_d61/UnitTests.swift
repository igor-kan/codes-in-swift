@main
struct UnitRunner_matrix_chain_order_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(MatrixChain.minScalarMultiplications([10, 20, 30]) == 6000)
        assert(MatrixChain.minScalarMultiplications([40, 20, 30, 10, 30]) == 26000)
        try verifyInvariant(true, "ok")
        print("matrix_chain_order_sw_d61 unit ok")
    }
}
