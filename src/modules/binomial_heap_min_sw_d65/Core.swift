public final class BinomialHeap {
    private final class Node {
        let key: Int
        var degree = 0
        var child: Node? = nil
        var sibling: Node? = nil
        init(_ key: Int) { self.key = key }
    }

    private var head: Node?
    public private(set) var count = 0

    public init() {}

    private func mergeRoots(_ a0: Node?, _ b0: Node?) -> Node? {
        var a = a0
        var b = b0
        if a == nil { return b }
        if b == nil { return a }
        var first: Node
        if a!.degree <= b!.degree {
            first = a!
            a = a!.sibling
        } else {
            first = b!
            b = b!.sibling
        }
        var tail = first
        while a != nil && b != nil {
            if a!.degree <= b!.degree {
                tail.sibling = a
                a = a!.sibling
            } else {
                tail.sibling = b
                b = b!.sibling
            }
            tail = tail.sibling!
        }
        tail.sibling = (a != nil) ? a : b
        return first
    }

    private func unionRoots(_ a0: Node?, _ b0: Node?) -> Node? {
        var merged = mergeRoots(a0, b0)
        if merged == nil { return nil }
        var prev: Node? = nil
        var curr = merged
        var next = curr!.sibling
        while next != nil {
            if curr!.degree != next!.degree || (next!.sibling != nil && next!.sibling!.degree == curr!.degree) {
                prev = curr
                curr = next
            } else if curr!.key <= next!.key {
                curr!.sibling = next!.sibling
                next!.sibling = curr!.child
                curr!.child = next
                curr!.degree += 1
            } else {
                if prev == nil { merged = next } else { prev!.sibling = next }
                curr!.sibling = next!.sibling
                next!.sibling = curr!.child
                curr!.child = next
                curr = next
                curr!.degree += 1
            }
            next = curr!.sibling
        }
        return merged
    }

    public func insert(_ key: Int) {
        let node = Node(key)
        head = unionRoots(head, node)
        count += 1
    }

    public func peekMin() -> Int? {
        var best: Node? = nil
        var cur = head
        while let c = cur {
            if best == nil || c.key < best!.key { best = c }
            cur = c.sibling
        }
        return best?.key
    }

    public func extractMin() -> Int? {
        guard let target = findMin() else { return nil }
        var prev: Node? = nil
        var cur = head
        while let c = cur, c !== target {
            prev = c
            cur = c.sibling
        }
        if prev == nil { head = target.sibling } else { prev!.sibling = target.sibling }
        var reversed: Node? = nil
        var child = target.child
        while let c = child {
            let next = c.sibling
            c.sibling = reversed
            reversed = c
            child = next
        }
        head = unionRoots(head, reversed)
        count -= 1
        return target.key
    }

    private func findMin() -> Node? {
        var best: Node? = nil
        var cur = head
        while let c = cur {
            if best == nil || c.key < best!.key { best = c }
            cur = c.sibling
        }
        return best
    }
}
