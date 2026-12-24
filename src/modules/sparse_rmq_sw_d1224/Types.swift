public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "sparse_rmq_sw_d1224", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
