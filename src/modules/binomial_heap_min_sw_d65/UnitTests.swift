@main
struct UnitRunner_binomial_heap_min_sw_d65 {
    static func main() throws {
        try requireNonEmpty(1)
        var heap = BinomialHeap()
        for v in [5, 3, 8, 1, 9] { heap.insert(v) }
        assert(heap.peekMin() == 1)
        assert(heap.extractMin() == 1)
        assert(heap.extractMin() == 3)
        assert(heap.extractMin() == 5)
        assert(heap.extractMin() == 8)
        assert(heap.extractMin() == 9)
        assert(heap.extractMin() == nil)
        assert(heap.count == 0)
        try verifyInvariant(true, "ok")
        print("binomial_heap_min_sw_d65 unit ok")
    }
}
