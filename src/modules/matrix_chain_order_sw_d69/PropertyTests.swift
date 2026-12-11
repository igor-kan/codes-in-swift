@main
struct PropRunner_matrix_chain_order_sw_d69 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        func brute(_ dims: [Int], _ i: Int, _ j: Int) -> Int {
            if i == j { return 0 }
            var best = Int.max
            for k in i..<j {
                let cost = brute(dims, i, k) + brute(dims, k + 1, j) + dims[i] * dims[k + 1] * dims[j + 1]
                if cost < best { best = cost }
            }
            return best
        }
        let cases: [[Int]] = [[3, 5, 7, 9], [2, 4, 6, 8, 10], [10, 20, 30]]
        for dims in cases {
            assert(MatrixChain.minMultiplications(dims) == brute(dims, 0, dims.count - 2))
        }
        assert(MatrixChain.minMultiplications([]) == 0)
        print("matrix_chain_order_sw_d69 prop ok")
    }
}
