public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "articulation_bridges_sw_d64", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
