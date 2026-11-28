@main
struct PropRunner_perlin_gradient_noise_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        var acc = 0.0
        for i in 0..<50 {
            for j in 0..<50 {
                acc += abs(PerlinNoise.noise2D(Double(i) * 0.37, Double(j) * 0.41))
            }
        }
        assert(acc / 2500.0 <= 2.0)
        let near = PerlinNoise.noise2D(0.1, 0.2)
        let nudged = PerlinNoise.noise2D(0.1 + 1e-6, 0.2)
        assert(abs(near - nudged) < 1e-2)
        print("perlin_gradient_noise_sw_d61 prop ok")
    }
}
