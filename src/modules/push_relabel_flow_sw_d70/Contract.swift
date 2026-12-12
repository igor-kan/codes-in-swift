public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "push_relabel_flow_sw_d70" }
    var moduleVersion: Int { 1 }
}
