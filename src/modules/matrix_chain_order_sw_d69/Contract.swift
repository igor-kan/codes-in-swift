public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "matrix_chain_order_sw_d69" }
    var moduleVersion: Int { 1 }
}
