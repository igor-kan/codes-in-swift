public struct ModuleMetadata: Sendable, Equatable {
    public let slug: String
    public let version: Int
    public init(slug: String = "lzw_codec_sw_d64", version: Int = 1) {
        self.slug = slug
        self.version = version
    }
}
