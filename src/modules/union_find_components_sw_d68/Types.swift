public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "union_find_components_sw_d68", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
