@main
struct UnitRunner_lru_cache_sw_d1223 {
    static func main() throws {
        try requireNonEmpty(1)
        var c = LruCache<Int>(capacity: 2)
        c.put(1, 10); c.put(2, 20); _ = c.get(1); c.put(3, 30)
        try verifyInvariant(c.get(2) == nil && c.get(3) == 30, "lru eviction mismatch")
        try verifyInvariant(true, "ok")
        print("lru_cache_sw_d1223 unit ok")
    }
}
