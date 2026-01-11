import Foundation

public struct PostThreadsIdPollRequestOptionsItem: Codable, Hashable, Sendable {
    /// Option text
    public let title: String
    /// Optional color for display
    public let color: String?
    /// Additional custom data
    public let extendedData: [String: JSONValue]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        title: String,
        color: String? = nil,
        extendedData: [String: JSONValue]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.title = title
        self.color = color
        self.extendedData = extendedData
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.title = try container.decode(String.self, forKey: .title)
        self.color = try container.decodeIfPresent(String.self, forKey: .color)
        self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.title, forKey: .title)
        try container.encodeIfPresent(self.color, forKey: .color)
        try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case title
        case color
        case extendedData
    }
}