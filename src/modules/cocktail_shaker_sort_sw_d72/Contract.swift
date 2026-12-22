public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "cocktail_shaker_sort_sw_d72" }
    var moduleVersion: Int { 1 }
}
