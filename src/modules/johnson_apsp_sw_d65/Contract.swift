public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "johnson_apsp_sw_d65" }
    var moduleVersion: Int { 1 }
}
