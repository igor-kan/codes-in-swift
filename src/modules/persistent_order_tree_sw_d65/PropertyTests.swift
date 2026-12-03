@main
struct PropRunner_persistent_order_tree_sw_d65 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let empty = PersistentOrderTree([])
        assert(empty.kthSmallest(0, 0, 1) == nil)
        let dup = PersistentOrderTree([4, 4, 4, 4])
        assert(dup.kthSmallest(0, 3, 2) == 4)
        assert(dup.kthSmallest(0, 1, 1) == 4)
        assert(dup.kthSmallest(0, 3, 5) == nil)
        let neg = PersistentOrderTree([-5, -1, -3])
        assert(neg.kthSmallest(0, 2, 1) == -5)
        assert(neg.kthSmallest(0, 2, 3) == -1)
        print("persistent_order_tree_sw_d65 prop ok")
    }
}
