@main
struct PropRunner_matrix_chain_order_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        assert(MatrixChain.minScalarMultiplications([5, 10, 3]) == 150)
        assert(MatrixChain.minScalarMultiplications([1, 1, 1, 1, 1]) == 3)
        assert(MatrixChain.minScalarMultiplications([7]) == 0)
        print("matrix_chain_order_sw_d61 prop ok")
    }
}
