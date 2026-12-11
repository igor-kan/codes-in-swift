public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "matrix_chain_order_sw_d69", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
