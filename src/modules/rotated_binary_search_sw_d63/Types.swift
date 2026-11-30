public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "rotated_binary_search_sw_d63", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
