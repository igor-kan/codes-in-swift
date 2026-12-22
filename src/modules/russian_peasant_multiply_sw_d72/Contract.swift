public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "russian_peasant_multiply_sw_d72" }
    var moduleVersion: Int { 1 }
}
