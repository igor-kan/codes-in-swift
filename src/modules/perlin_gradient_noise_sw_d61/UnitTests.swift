@main
struct UnitRunner_perlin_gradient_noise_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(abs(PerlinNoise.noise2D(3.0, 4.0)) < 1e-12)
        let sample = PerlinNoise.noise2D(1.25, 2.75)
        assert(sample == PerlinNoise.noise2D(1.25, 2.75))
        assert(abs(sample) <= 2.0)
        try verifyInvariant(true, "ok")
        print("perlin_gradient_noise_sw_d61 unit ok")
    }
}
