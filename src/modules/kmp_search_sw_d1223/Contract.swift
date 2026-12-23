public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "kmp_search_sw_d1223" }
    var moduleVersion: Int { 1 }
}
