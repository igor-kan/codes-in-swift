public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "lis_tails_sw_d64" }
    var moduleVersion: Int { 1 }
}
