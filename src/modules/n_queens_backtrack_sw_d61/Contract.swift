public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "n_queens_backtrack_sw_d61" }
    var moduleVersion: Int { 1 }
}
