public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "knapsack_01_dp_sw_d63" }
    var moduleVersion: Int { 1 }
}
