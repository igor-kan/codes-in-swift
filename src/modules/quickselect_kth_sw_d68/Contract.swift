public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "quickselect_kth_sw_d68" }
    var moduleVersion: Int { 1 }
}
