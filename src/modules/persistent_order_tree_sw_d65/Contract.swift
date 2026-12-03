public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "persistent_order_tree_sw_d65" }
    var moduleVersion: Int { 1 }
}
