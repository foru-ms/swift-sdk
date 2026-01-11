import Foundation

/// Poll data
public struct GetThreadsResponseDataItemPoll: Codable, Hashable, Sendable {
    /// Poll title
    public let title: String
    /// Poll options
    public let options: [GetThreadsResponseDataItemPollOptionsItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        title: String,
        options: [GetThreadsResponseDataItemPollOptionsItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.title = title
        self.options = options
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.title = try container.decode(String.self, forKey: .title)
        self.options = try container.decode([GetThreadsResponseDataItemPollOptionsItem].self, forKey: .options)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.title, forKey: .title)
        try container.encode(self.options, forKey: .options)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case title
        case options
    }
}