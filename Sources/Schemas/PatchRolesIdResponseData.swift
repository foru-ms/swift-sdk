import Foundation

public struct PatchRolesIdResponseData: Codable, Hashable, Sendable {
    /// Role name
    public let name: String
    /// Role slug (unique identifier)
    public let slug: String?
    /// Role description
    public let description: String?
    /// Role color hex
    public let color: String?
    /// Extended data
    public let extendedData: [String: JSONValue]?
    public let id: String
    /// Role creation timestamp
    public let createdAt: String
    /// Role last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        slug: String? = nil,
        description: String? = nil,
        color: String? = nil,
        extendedData: [String: JSONValue]? = nil,
        id: String,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.slug = slug
        self.description = description
        self.color = color
        self.extendedData = extendedData
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.slug = try container.decodeIfPresent(String.self, forKey: .slug)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.color = try container.decodeIfPresent(String.self, forKey: .color)
        self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
        self.id = try container.decode(String.self, forKey: .id)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.slug, forKey: .slug)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.color, forKey: .color)
        try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case slug
        case description
        case color
        case extendedData
        case id
        case createdAt
        case updatedAt
    }
}