import Foundation

public struct GetThreadsResponseDataItem: Codable, Hashable, Sendable {
    /// Thread title
    public let title: String
    /// Thread content (Markdown supported)
    public let body: String
    /// Author user ID (required for API key auth, ignored for JWT auth)
    public let userId: String?
    /// List of tag slugs, names, or IDs to attach
    public let tags: [String]?
    /// Poll data
    public let poll: GetThreadsResponseDataItemPoll?
    public let id: String
    /// URL-friendly identifier
    public let slug: Nullable<String>
    /// Whether thread is locked
    public let locked: Nullable<Bool>
    /// Whether thread is pinned
    public let pinned: Nullable<Bool>
    /// View count
    public let views: Int
    /// Number of posts/replies
    public let postsCount: Int
    /// Timestamp of the last post
    public let lastPostAt: Nullable<String>
    /// Custom metadata
    public let extendedData: Nullable<[String: JSONValue]>
    public let createdAt: String
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        title: String,
        body: String,
        userId: String? = nil,
        tags: [String]? = nil,
        poll: GetThreadsResponseDataItemPoll? = nil,
        id: String,
        slug: Nullable<String>,
        locked: Nullable<Bool>,
        pinned: Nullable<Bool>,
        views: Int,
        postsCount: Int,
        lastPostAt: Nullable<String>,
        extendedData: Nullable<[String: JSONValue]>,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.title = title
        self.body = body
        self.userId = userId
        self.tags = tags
        self.poll = poll
        self.id = id
        self.slug = slug
        self.locked = locked
        self.pinned = pinned
        self.views = views
        self.postsCount = postsCount
        self.lastPostAt = lastPostAt
        self.extendedData = extendedData
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.title = try container.decode(String.self, forKey: .title)
        self.body = try container.decode(String.self, forKey: .body)
        self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
        self.tags = try container.decodeIfPresent([String].self, forKey: .tags)
        self.poll = try container.decodeIfPresent(GetThreadsResponseDataItemPoll.self, forKey: .poll)
        self.id = try container.decode(String.self, forKey: .id)
        self.slug = try container.decode(Nullable<String>.self, forKey: .slug)
        self.locked = try container.decode(Nullable<Bool>.self, forKey: .locked)
        self.pinned = try container.decode(Nullable<Bool>.self, forKey: .pinned)
        self.views = try container.decode(Int.self, forKey: .views)
        self.postsCount = try container.decode(Int.self, forKey: .postsCount)
        self.lastPostAt = try container.decode(Nullable<String>.self, forKey: .lastPostAt)
        self.extendedData = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .extendedData)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.title, forKey: .title)
        try container.encode(self.body, forKey: .body)
        try container.encodeIfPresent(self.userId, forKey: .userId)
        try container.encodeIfPresent(self.tags, forKey: .tags)
        try container.encodeIfPresent(self.poll, forKey: .poll)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.slug, forKey: .slug)
        try container.encode(self.locked, forKey: .locked)
        try container.encode(self.pinned, forKey: .pinned)
        try container.encode(self.views, forKey: .views)
        try container.encode(self.postsCount, forKey: .postsCount)
        try container.encode(self.lastPostAt, forKey: .lastPostAt)
        try container.encode(self.extendedData, forKey: .extendedData)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case title
        case body
        case userId
        case tags
        case poll
        case id
        case slug
        case locked
        case pinned
        case views
        case postsCount
        case lastPostAt
        case extendedData
        case createdAt
        case updatedAt
    }
}