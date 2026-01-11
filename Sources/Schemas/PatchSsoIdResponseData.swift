import Foundation

public struct PatchSsoIdResponseData: Codable, Hashable, Sendable {
    public let id: String
    /// SSO provider type
    public let provider: PatchSsoIdResponseDataProvider
    /// Email domain for this provider
    public let domain: String
    /// Whether SSO is active
    public let active: Bool
    /// SSO configuration creation timestamp
    public let createdAt: String
    /// SSO configuration last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        provider: PatchSsoIdResponseDataProvider,
        domain: String,
        active: Bool,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.provider = provider
        self.domain = domain
        self.active = active
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.provider = try container.decode(PatchSsoIdResponseDataProvider.self, forKey: .provider)
        self.domain = try container.decode(String.self, forKey: .domain)
        self.active = try container.decode(Bool.self, forKey: .active)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.provider, forKey: .provider)
        try container.encode(self.domain, forKey: .domain)
        try container.encode(self.active, forKey: .active)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case provider
        case domain
        case active
        case createdAt
        case updatedAt
    }
}