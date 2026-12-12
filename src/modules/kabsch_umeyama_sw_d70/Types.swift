public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "kabsch_umeyama_sw_d70", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
