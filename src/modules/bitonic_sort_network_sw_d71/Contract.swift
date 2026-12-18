public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "bitonic_sort_network_sw_d71" }
    var moduleVersion: Int { 1 }
}
