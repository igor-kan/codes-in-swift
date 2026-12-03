public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "egg_dropping_dp_sw_d65" }
    var moduleVersion: Int { 1 }
}
