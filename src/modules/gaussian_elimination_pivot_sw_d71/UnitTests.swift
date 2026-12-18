@main
struct UnitRunner_gaussian_elimination_pivot_sw_d71 {
    static func main() throws {
        try requireNonEmpty(1)
        if let x = GaussSolve.solve([[2, 1, -1], [-3, -1, 2], [-2, 1, 2]], [8, -11, -3]) {
            assert(abs(x[0] - 2) < 1e-9 && abs(x[1] - 3) < 1e-9 && abs(x[2] + 1) < 1e-9)
        } else { assertionFailure("expected solution") }
        let diag = GaussSolve.solve([[1, 0], [0, 2]], [3, 4])
        assert(diag != nil && abs(diag![0] - 3) < 1e-9 && abs(diag![1] - 2) < 1e-9)
        assert(GaussSolve.solve([[1, 2], [2, 4]], [1, 2]) == nil)
        try verifyInvariant(true, "ok")
        print("gaussian_elimination_pivot_sw_d71 unit ok")
    }
}
