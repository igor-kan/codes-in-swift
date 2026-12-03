@main
struct PropRunner_binomial_heap_min_sw_d65 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        var heap = BinomialHeap()
        for v in [4, 4, 2, 7] { heap.insert(v) }
        assert(heap.count == 4)
        assert(heap.peekMin() == 2)
        assert(heap.extractMin() == 2)
        assert(heap.peekMin() == 4)
        assert(heap.extractMin() == 4)
        assert(heap.extractMin() == 4)
        assert(heap.extractMin() == 7)
        assert(heap.extractMin() == nil)
        print("binomial_heap_min_sw_d65 prop ok")
    }
}
