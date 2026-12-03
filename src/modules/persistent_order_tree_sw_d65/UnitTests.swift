@main
struct UnitRunner_persistent_order_tree_sw_d65 {
    static func main() throws {
        try requireNonEmpty(1)
        let tree = PersistentOrderTree([7, 1, 9, 3, 5])
        assert(tree.kthSmallest(0, 4, 1) == 1)
        assert(tree.kthSmallest(0, 4, 3) == 5)
        assert(tree.kthSmallest(0, 4, 5) == 9)
        assert(tree.kthSmallest(0, 2, 2) == 7)
        assert(tree.kthSmallest(1, 4, 3) == 5)
        try verifyInvariant(true, "ok")
        print("persistent_order_tree_sw_d65 unit ok")
    }
}
