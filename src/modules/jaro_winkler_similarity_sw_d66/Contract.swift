public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "jaro_winkler_similarity_sw_d66" }
    var moduleVersion: Int { 1 }
}
