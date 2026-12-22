public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "largest_rectangle_histogram_sw_d72" }
    var moduleVersion: Int { 1 }
}
