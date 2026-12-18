public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "gaussian_elimination_pivot_sw_d71" }
    var moduleVersion: Int { 1 }
}
