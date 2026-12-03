public final class PersistentOrderTree {
    private final class Node {
        let count: Int
        let left: Node?
        let right: Node?
        init(_ count: Int, _ left: Node?, _ right: Node?) {
            self.count = count
            self.left = left
            self.right = right
        }
    }

    private let roots: [Node?]
    private let lowValue: Int
    private let highValue: Int

    public init(_ values: [Int]) {
        let lo = values.min() ?? 0
        let hi = values.max() ?? 0
        self.lowValue = lo
        self.highValue = hi
        var built: [Node?] = [nil]
        var current: Node? = nil
        for value in values {
            current = PersistentOrderTree.insert(current, lo, hi, value)
            built.append(current)
        }
        self.roots = built
    }

    private static func insert(_ node: Node?, _ lo: Int, _ hi: Int, _ value: Int) -> Node {
        if lo == hi {
            return Node((node?.count ?? 0) + 1, node?.left, node?.right)
        }
        let mid = (lo + hi) / 2
        if value <= mid {
            return Node((node?.count ?? 0) + 1, insert(node?.left, lo, mid, value), node?.right)
        }
        return Node((node?.count ?? 0) + 1, node?.left, insert(node?.right, mid + 1, hi, value))
    }

    public func kthSmallest(_ left: Int, _ right: Int, _ k: Int) -> Int? {
        guard left >= 0, right < roots.count - 1, left <= right, k >= 1, k <= right - left + 1 else {
            return nil
        }
        return PersistentOrderTree.query(roots[left], roots[right + 1], lowValue, highValue, k)
    }

    private static func query(_ before: Node?, _ after: Node?, _ lo: Int, _ hi: Int, _ k: Int) -> Int {
        if lo == hi { return lo }
        let mid = (lo + hi) / 2
        let leftCount = (after?.left?.count ?? 0) - (before?.left?.count ?? 0)
        if k <= leftCount {
            return query(before?.left, after?.left, lo, mid, k)
        }
        return query(before?.right, after?.right, mid + 1, hi, k - leftCount)
    }
}
