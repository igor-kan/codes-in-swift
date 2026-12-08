public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "sieve_eratosthenes_sw_d67" }
    var moduleVersion: Int { 1 }
}
