import Foundation

public struct ThreadList: Codable, Hashable, Sendable {
    /// Items per page (max 75)
    public let limit: Double?
    /// Cursor for pagination
    public let cursor: String?
    /// Search term for title
    public let search: String?
    /// Filter by tag ID
    public let tagId: String?
    /// Filter by author ID
    public let userId: String?
    /// Sort criteria
    public let sort: ThreadListSort?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        limit: Double? = nil,
        cursor: String? = nil,
        search: String? = nil,
        tagId: String? = nil,
        userId: String? = nil,
        sort: ThreadListSort? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.limit = limit
        self.cursor = cursor
        self.search = search
        self.tagId = tagId
        self.userId = userId
        self.sort = sort
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.limit = try container.decodeIfPresent(Double.self, forKey: .limit)
        self.cursor = try container.decodeIfPresent(String.self, forKey: .cursor)
        self.search = try container.decodeIfPresent(String.self, forKey: .search)
        self.tagId = try container.decodeIfPresent(String.self, forKey: .tagId)
        self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
        self.sort = try container.decodeIfPresent(ThreadListSort.self, forKey: .sort)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.cursor, forKey: .cursor)
        try container.encodeIfPresent(self.search, forKey: .search)
        try container.encodeIfPresent(self.tagId, forKey: .tagId)
        try container.encodeIfPresent(self.userId, forKey: .userId)
        try container.encodeIfPresent(self.sort, forKey: .sort)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case limit
        case cursor
        case search
        case tagId
        case userId
        case sort
    }
}