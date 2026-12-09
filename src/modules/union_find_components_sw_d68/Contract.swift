public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "union_find_components_sw_d68" }
    var moduleVersion: Int { 1 }
}
