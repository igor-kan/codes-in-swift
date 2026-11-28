public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "needleman_wunsch_align_sw_d61", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
