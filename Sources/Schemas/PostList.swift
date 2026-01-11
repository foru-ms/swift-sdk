import Foundation

public struct PostList: Codable, Hashable, Sendable {
    /// Items per page (max 75)
    public let limit: Double?
    /// Cursor for pagination
    public let cursor: String?
    /// Filter posts by author ID
    public let userId: String?
    /// Sort posts by creation time
    public let sort: PostListSort?
    /// Search within post body
    public let search: String?
    /// Filter by interaction type
    public let type: PostListType?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        limit: Double? = nil,
        cursor: String? = nil,
        userId: String? = nil,
        sort: PostListSort? = nil,
        search: String? = nil,
        type: PostListType? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.limit = limit
        self.cursor = cursor
        self.userId = userId
        self.sort = sort
        self.search = search
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.limit = try container.decodeIfPresent(Double.self, forKey: .limit)
        self.cursor = try container.decodeIfPresent(String.self, forKey: .cursor)
        self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
        self.sort = try container.decodeIfPresent(PostListSort.self, forKey: .sort)
        self.search = try container.decodeIfPresent(String.self, forKey: .search)
        self.type = try container.decodeIfPresent(PostListType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.cursor, forKey: .cursor)
        try container.encodeIfPresent(self.userId, forKey: .userId)
        try container.encodeIfPresent(self.sort, forKey: .sort)
        try container.encodeIfPresent(self.search, forKey: .search)
        try container.encodeIfPresent(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case limit
        case cursor
        case userId
        case sort
        case search
        case type
    }
}