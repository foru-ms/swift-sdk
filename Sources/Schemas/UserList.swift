import Foundation

public struct UserList: Codable, Hashable, Sendable {
    /// Items per page (max 75)
    public let limit: Double?
    /// Cursor for pagination
    public let cursor: String?
    /// Search by username or display name
    public let search: String?
    /// Sort by creation date
    public let sort: UserListSort?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        limit: Double? = nil,
        cursor: String? = nil,
        search: String? = nil,
        sort: UserListSort? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.limit = limit
        self.cursor = cursor
        self.search = search
        self.sort = sort
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.limit = try container.decodeIfPresent(Double.self, forKey: .limit)
        self.cursor = try container.decodeIfPresent(String.self, forKey: .cursor)
        self.search = try container.decodeIfPresent(String.self, forKey: .search)
        self.sort = try container.decodeIfPresent(UserListSort.self, forKey: .sort)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.cursor, forKey: .cursor)
        try container.encodeIfPresent(self.search, forKey: .search)
        try container.encodeIfPresent(self.sort, forKey: .sort)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case limit
        case cursor
        case search
        case sort
    }
}