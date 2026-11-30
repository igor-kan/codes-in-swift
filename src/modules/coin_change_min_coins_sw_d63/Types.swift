public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "coin_change_min_coins_sw_d63", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
