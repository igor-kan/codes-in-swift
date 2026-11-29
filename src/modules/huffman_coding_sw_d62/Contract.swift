public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "huffman_coding_sw_d62" }
    var moduleVersion: Int { 1 }
}
