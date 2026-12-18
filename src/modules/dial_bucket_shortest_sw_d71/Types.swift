public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "dial_bucket_shortest_sw_d71", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
