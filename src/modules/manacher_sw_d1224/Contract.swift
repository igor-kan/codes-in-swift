public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "manacher_sw_d1224" }
    var moduleVersion: Int { 1 }
}
