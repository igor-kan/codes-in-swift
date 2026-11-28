@main
struct PropRunner_floyd_steinberg_dither_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let flatZero = FloydSteinberg.dither([Double](repeating: 0.0, count: 25), width: 5, height: 5)
        assert(flatZero.allSatisfy { $0 == 0.0 })
        let flatOne = FloydSteinberg.dither([Double](repeating: 1.0, count: 25), width: 5, height: 5)
        assert(flatOne.allSatisfy { $0 == 1.0 })
        let half = FloydSteinberg.dither([Double](repeating: 0.5, count: 100), width: 10, height: 10)
        let mean = half.reduce(0.0, +) / 100.0
        assert(abs(mean - 0.5) <= 0.2)
        print("floyd_steinberg_dither_sw_d61 prop ok")
    }
}
