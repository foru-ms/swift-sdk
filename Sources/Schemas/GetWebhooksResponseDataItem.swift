import Foundation

public struct GetWebhooksResponseDataItem: Codable, Hashable, Sendable {
    public let id: String
    /// Webhook name
    public let name: String
    /// Webhook endpoint URL
    public let url: String
    /// Event types to trigger on
    public let events: [String]
    /// Whether webhook is active
    public let active: Bool
    /// Last trigger timestamp
    public let lastTriggered: Nullable<String>
    /// Consecutive failure count
    public let failureCount: Int
    /// Webhook creation timestamp
    public let createdAt: String
    /// Webhook last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        name: String,
        url: String,
        events: [String],
        active: Bool,
        lastTriggered: Nullable<String>,
        failureCount: Int,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.url = url
        self.events = events
        self.active = active
        self.lastTriggered = lastTriggered
        self.failureCount = failureCount
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.url = try container.decode(String.self, forKey: .url)
        self.events = try container.decode([String].self, forKey: .events)
        self.active = try container.decode(Bool.self, forKey: .active)
        self.lastTriggered = try container.decode(Nullable<String>.self, forKey: .lastTriggered)
        self.failureCount = try container.decode(Int.self, forKey: .failureCount)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.url, forKey: .url)
        try container.encode(self.events, forKey: .events)
        try container.encode(self.active, forKey: .active)
        try container.encode(self.lastTriggered, forKey: .lastTriggered)
        try container.encode(self.failureCount, forKey: .failureCount)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case url
        case events
        case active
        case lastTriggered
        case failureCount
        case createdAt
        case updatedAt
    }
}