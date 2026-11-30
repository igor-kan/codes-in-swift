public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "word_trie_prefix_count_sw_d63", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
