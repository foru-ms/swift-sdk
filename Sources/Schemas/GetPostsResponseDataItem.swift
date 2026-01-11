import Foundation

public struct GetPostsResponseDataItem: Codable, Hashable, Sendable {
    /// Thread ID to post in
    public let threadId: String
    /// Post content (Markdown supported)
    public let body: String
    /// Author user ID (required for API key auth, ignored for JWT auth)
    public let userId: String?
    /// Parent post ID for threading
    public let parentId: String?
    public let extendedData: [String: JSONValue]?
    public let id: String
    /// Nesting level for threaded replies
    public let depth: Nullable<Int>
    /// Post creation timestamp
    public let createdAt: String
    /// Post last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        threadId: String,
        body: String,
        userId: String? = nil,
        parentId: String? = nil,
        extendedData: [String: JSONValue]? = nil,
        id: String,
        depth: Nullable<Int>,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.threadId = threadId
        self.body = body
        self.userId = userId
        self.parentId = parentId
        self.extendedData = extendedData
        self.id = id
        self.depth = depth
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.threadId = try container.decode(String.self, forKey: .threadId)
        self.body = try container.decode(String.self, forKey: .body)
        self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
        self.parentId = try container.decodeIfPresent(String.self, forKey: .parentId)
        self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
        self.id = try container.decode(String.self, forKey: .id)
        self.depth = try container.decode(Nullable<Int>.self, forKey: .depth)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.threadId, forKey: .threadId)
        try container.encode(self.body, forKey: .body)
        try container.encodeIfPresent(self.userId, forKey: .userId)
        try container.encodeIfPresent(self.parentId, forKey: .parentId)
        try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.depth, forKey: .depth)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case threadId
        case body
        case userId
        case parentId
        case extendedData
        case id
        case depth
        case createdAt
        case updatedAt
    }
}