public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "ramer_douglas_peucker_sw_d70", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
