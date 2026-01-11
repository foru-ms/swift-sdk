import Foundation

public struct GetPrivateMessagesIdRepliesResponseData: Codable, Hashable, Sendable {
    public let items: [GetPrivateMessagesIdRepliesResponseDataItemsItem]
    public let nextCursor: String?
    public let count: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        items: [GetPrivateMessagesIdRepliesResponseDataItemsItem],
        nextCursor: String? = nil,
        count: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.items = items
        self.nextCursor = nextCursor
        self.count = count
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.items = try container.decode([GetPrivateMessagesIdRepliesResponseDataItemsItem].self, forKey: .items)
        self.nextCursor = try container.decodeIfPresent(String.self, forKey: .nextCursor)
        self.count = try container.decode(Int.self, forKey: .count)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.items, forKey: .items)
        try container.encodeIfPresent(self.nextCursor, forKey: .nextCursor)
        try container.encode(self.count, forKey: .count)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case items
        case nextCursor
        case count
    }
}