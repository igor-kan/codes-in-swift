public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "gauss_hermite_quad_sw_d73" }
    var moduleVersion: Int { 1 }
}
