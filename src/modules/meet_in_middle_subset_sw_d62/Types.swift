public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "meet_in_middle_subset_sw_d62", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
