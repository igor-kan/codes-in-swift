@main
struct PropRunner_gaussian_elimination_pivot_sw_d71 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let a: [[Double]] = [[4, 1, 0], [1, 3, 1], [0, 1, 2]]
        let b: [Double] = [1, 2, 3]
        guard let x = GaussSolve.solve(a, b) else { fatalError("solve failed") }
        for i in 0..<3 {
            let res = a[i][0] * x[0] + a[i][1] * x[1] + a[i][2] * x[2] - b[i]
            assert(abs(res) < 1e-9)
        }
        let perm = GaussSolve.solve([[0, 1], [1, 0]], [5, 7])
        assert(perm != nil && abs(perm![0] - 7) < 1e-9 && abs(perm![1] - 5) < 1e-9)
        assert(GaussSolve.solve([], []) == nil)
        print("gaussian_elimination_pivot_sw_d71 prop ok")
    }
}
