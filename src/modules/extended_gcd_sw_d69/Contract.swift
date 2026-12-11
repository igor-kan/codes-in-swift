public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "extended_gcd_sw_d69" }
    var moduleVersion: Int { 1 }
}
