public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "bellman_ford_shortest_sw_d64" }
    var moduleVersion: Int { 1 }
}
