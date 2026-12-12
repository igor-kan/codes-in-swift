public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "kabsch_umeyama_sw_d70" }
    var moduleVersion: Int { 1 }
}
