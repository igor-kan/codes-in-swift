public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "gaussian_elimination_pivot_sw_d71", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
