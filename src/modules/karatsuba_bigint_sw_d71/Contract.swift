public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "karatsuba_bigint_sw_d71" }
    var moduleVersion: Int { 1 }
}
