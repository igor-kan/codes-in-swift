public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "bareiss_det_sw_d73", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
