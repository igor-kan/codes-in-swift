public protocol TaggedAlgorithm: Sendable {
    var tag: String { get }
    var moduleVersion: Int { get }
}

public extension TaggedAlgorithm {
    var tag: String { "soundex_phonetic_sw_d66" }
    var moduleVersion: Int { 1 }
}
