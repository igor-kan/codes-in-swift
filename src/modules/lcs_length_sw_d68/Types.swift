public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "lcs_length_sw_d68", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
