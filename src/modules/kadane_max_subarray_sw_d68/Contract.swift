public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "kadane_max_subarray_sw_d68" }
    var moduleVersion: Int { 1 }
}
