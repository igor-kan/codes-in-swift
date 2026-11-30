public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "dijkstra_binary_heap_sw_d63" }
    var moduleVersion: Int { 1 }
}
