@main
struct UnitRunner_floyd_steinberg_dither_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        let src = [0.0, 0.25, 0.5, 0.75, 0.9, 1.0]
        let out = FloydSteinberg.dither(src, width: 3, height: 2)
        assert(out.count == 6)
        assert(out.allSatisfy { $0 == 0.0 || $0 == 1.0 })
        assert(FloydSteinberg.dither([0.5], width: 2, height: 2).isEmpty)
        try verifyInvariant(true, "ok")
        print("floyd_steinberg_dither_sw_d61 unit ok")
    }
}
