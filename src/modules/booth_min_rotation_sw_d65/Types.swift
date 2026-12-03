public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "booth_min_rotation_sw_d65", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
