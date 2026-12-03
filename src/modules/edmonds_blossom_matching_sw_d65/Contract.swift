public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "edmonds_blossom_matching_sw_d65" }
    var moduleVersion: Int { 1 }
}
