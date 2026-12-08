public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "sieve_eratosthenes_sw_d67", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
