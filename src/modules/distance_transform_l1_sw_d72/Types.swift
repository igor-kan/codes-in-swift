public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "distance_transform_l1_sw_d72", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
