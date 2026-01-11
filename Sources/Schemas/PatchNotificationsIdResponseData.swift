import Foundation

public struct PatchNotificationsIdResponseData: Codable, Hashable, Sendable {
    public let id: String
    /// Recipient user ID
    public let userId: String
    /// User ID who triggered the notification
    public let notifierId: String
    /// Notification type
    public let type: Nullable<String>
    /// Notification text content
    public let description: Nullable<String>
    /// Notification status (read, unread, dismissed, archived)
    public let status: Nullable<String>
    /// Related thread ID
    public let threadId: Nullable<String>
    /// Related post ID
    public let postId: Nullable<String>
    /// Related private message ID
    public let privateMessageId: Nullable<String>
    /// Additional notification data
    public let extendedData: Nullable<[String: JSONValue]>
    /// Notification creation timestamp
    public let createdAt: String
    /// Notification last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        userId: String,
        notifierId: String,
        type: Nullable<String>,
        description: Nullable<String>,
        status: Nullable<String>,
        threadId: Nullable<String>,
        postId: Nullable<String>,
        privateMessageId: Nullable<String>,
        extendedData: Nullable<[String: JSONValue]>,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.userId = userId
        self.notifierId = notifierId
        self.type = type
        self.description = description
        self.status = status
        self.threadId = threadId
        self.postId = postId
        self.privateMessageId = privateMessageId
        self.extendedData = extendedData
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.userId = try container.decode(String.self, forKey: .userId)
        self.notifierId = try container.decode(String.self, forKey: .notifierId)
        self.type = try container.decode(Nullable<String>.self, forKey: .type)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.status = try container.decode(Nullable<String>.self, forKey: .status)
        self.threadId = try container.decode(Nullable<String>.self, forKey: .threadId)
        self.postId = try container.decode(Nullable<String>.self, forKey: .postId)
        self.privateMessageId = try container.decode(Nullable<String>.self, forKey: .privateMessageId)
        self.extendedData = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .extendedData)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.userId, forKey: .userId)
        try container.encode(self.notifierId, forKey: .notifierId)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.threadId, forKey: .threadId)
        try container.encode(self.postId, forKey: .postId)
        try container.encode(self.privateMessageId, forKey: .privateMessageId)
        try container.encode(self.extendedData, forKey: .extendedData)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case userId
        case notifierId
        case type
        case description
        case status
        case threadId
        case postId
        case privateMessageId
        case extendedData
        case createdAt
        case updatedAt
    }
}