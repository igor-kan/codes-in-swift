@main
struct PropRunner_lru_cache_sw_d1223 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        var c = LruCache<Int>(capacity: 3)
        for i in 1...10 { c.put(i, i * 2) }
        try verifyInvariant(c.get(1) == nil && c.get(10) == 20, "lru bound mismatch")
        print("lru_cache_sw_d1223 prop ok")
    }
}
