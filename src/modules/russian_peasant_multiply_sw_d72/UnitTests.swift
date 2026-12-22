@main
struct UnitRunner_russian_peasant_multiply_sw_d72 {
    static func main() throws {
        try requireNonEmpty(1)
        assert(RussianPeasant.multiply(13, 17) == 221)
        assert(RussianPeasant.multiply(0, 12345) == 0)
        assert(RussianPeasant.multiply(-7, 6) == -42)
        assert(RussianPeasant.multiply(-8, -9) == 72)
        assert(RussianPeasant.multiply(1000, 1000) == 1_000_000)
        assert(RussianPeasant.multiply(1, -999) == -999)
        try verifyInvariant(true, "ok")
        print("russian_peasant_multiply_sw_d72 unit ok")
    }
}
