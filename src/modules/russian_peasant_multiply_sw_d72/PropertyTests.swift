@main
struct PropRunner_russian_peasant_multiply_sw_d72 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let pairs: [(Int, Int)] = [(12, 34), (255, 257), (1024, 4096), (98765, 4321), (-31, 47), (0, 999)]
        for (a, b) in pairs {
            assert(RussianPeasant.multiply(a, b) == a * b)
            assert(RussianPeasant.multiply(a, b) == RussianPeasant.multiply(b, a))
        }
        let a = 1234
        let b = 5678
        let c = 910
        assert(RussianPeasant.multiply(a, b + c) == RussianPeasant.multiply(a, b) + RussianPeasant.multiply(a, c))
        assert(RussianPeasant.multiply(a, 1) == a)
        assert(RussianPeasant.multiply(a, -1) == -a)
        print("russian_peasant_multiply_sw_d72 prop ok")
    }
}
