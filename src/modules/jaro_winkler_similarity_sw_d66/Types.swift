public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "jaro_winkler_similarity_sw_d66", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
