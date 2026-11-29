public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "meet_in_middle_subset_sw_d62" }
    var moduleVersion: Int { 1 }
}
