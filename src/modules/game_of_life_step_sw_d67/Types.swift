public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "game_of_life_step_sw_d67", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
