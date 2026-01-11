import Foundation

public struct GetReportsResponseDataItem: Codable, Hashable, Sendable {
    /// Report type (e.g. spam, abuse)
    public let type: String
    /// Reason for reporting
    public let description: String?
    /// Reporter user ID (required for API key auth, ignored for JWT auth)
    public let userId: String?
    /// ID of user being reported
    public let reportedId: String?
    /// ID of thread being reported
    public let threadId: String?
    /// ID of post being reported
    public let postId: String?
    /// ID of private message being reported
    public let privateMessageId: String?
    public let id: String
    /// Report status (pending, reviewed, resolved, dismissed)
    public let status: Nullable<String>
    /// Report creation timestamp
    public let createdAt: String
    /// Report last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        type: String,
        description: String? = nil,
        userId: String? = nil,
        reportedId: String? = nil,
        threadId: String? = nil,
        postId: String? = nil,
        privateMessageId: String? = nil,
        id: String,
        status: Nullable<String>,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.type = type
        self.description = description
        self.userId = userId
        self.reportedId = reportedId
        self.threadId = threadId
        self.postId = postId
        self.privateMessageId = privateMessageId
        self.id = id
        self.status = status
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.decode(String.self, forKey: .type)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
        self.reportedId = try container.decodeIfPresent(String.self, forKey: .reportedId)
        self.threadId = try container.decodeIfPresent(String.self, forKey: .threadId)
        self.postId = try container.decodeIfPresent(String.self, forKey: .postId)
        self.privateMessageId = try container.decodeIfPresent(String.self, forKey: .privateMessageId)
        self.id = try container.decode(String.self, forKey: .id)
        self.status = try container.decode(Nullable<String>.self, forKey: .status)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.type, forKey: .type)
        try container.encodeIfPresent(self.description, forKey: .description)
        try container.encodeIfPresent(self.userId, forKey: .userId)
        try container.encodeIfPresent(self.reportedId, forKey: .reportedId)
        try container.encodeIfPresent(self.threadId, forKey: .threadId)
        try container.encodeIfPresent(self.postId, forKey: .postId)
        try container.encodeIfPresent(self.privateMessageId, forKey: .privateMessageId)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
        case description
        case userId
        case reportedId
        case threadId
        case postId
        case privateMessageId
        case id
        case status
        case createdAt
        case updatedAt
    }
}