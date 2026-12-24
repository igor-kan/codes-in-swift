public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "z_algo_sw_d1224" }
    var moduleVersion: Int { 1 }
}
