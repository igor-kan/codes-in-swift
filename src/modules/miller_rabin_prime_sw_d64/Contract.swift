public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "miller_rabin_prime_sw_d64" }
    var moduleVersion: Int { 1 }
}
