import Foundation

public struct GetPrivateMessagesResponseDataItem: Codable, Hashable, Sendable {
    /// Recipient User ID
    public let recipientId: String
    /// Sender user ID (required for API key auth, ignored for JWT auth)
    public let senderId: String?
    /// Message title (optional for replies)
    public let title: String?
    /// Message content
    public let body: String
    /// Parent Message ID (for replies)
    public let parentId: String?
    /// Extended data
    public let extendedData: [String: JSONValue]?
    public let id: String
    /// Message status (sent, delivered, read, archived)
    public let status: Nullable<String>
    /// Message sent timestamp
    public let createdAt: String
    /// Message last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        recipientId: String,
        senderId: String? = nil,
        title: String? = nil,
        body: String,
        parentId: String? = nil,
        extendedData: [String: JSONValue]? = nil,
        id: String,
        status: Nullable<String>,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.recipientId = recipientId
        self.senderId = senderId
        self.title = title
        self.body = body
        self.parentId = parentId
        self.extendedData = extendedData
        self.id = id
        self.status = status
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.recipientId = try container.decode(String.self, forKey: .recipientId)
        self.senderId = try container.decodeIfPresent(String.self, forKey: .senderId)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.body = try container.decode(String.self, forKey: .body)
        self.parentId = try container.decodeIfPresent(String.self, forKey: .parentId)
        self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
        self.id = try container.decode(String.self, forKey: .id)
        self.status = try container.decode(Nullable<String>.self, forKey: .status)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.recipientId, forKey: .recipientId)
        try container.encodeIfPresent(self.senderId, forKey: .senderId)
        try container.encodeIfPresent(self.title, forKey: .title)
        try container.encode(self.body, forKey: .body)
        try container.encodeIfPresent(self.parentId, forKey: .parentId)
        try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case recipientId
        case senderId
        case title
        case body
        case parentId
        case extendedData
        case id
        case status
        case createdAt
        case updatedAt
    }
}