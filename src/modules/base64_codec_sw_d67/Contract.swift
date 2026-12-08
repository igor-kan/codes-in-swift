public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "base64_codec_sw_d67" }
    var moduleVersion: Int { 1 }
}
