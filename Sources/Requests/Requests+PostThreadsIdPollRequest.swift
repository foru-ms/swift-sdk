import Foundation

extension Requests {
    public struct PostThreadsIdPollRequest: Codable, Hashable, Sendable {
        /// Poll question/title
        public let title: String
        /// Poll options (2-20)
        public let options: [PostThreadsIdPollRequestOptionsItem]
        /// Optional expiration time
        public let expiresAt: Date?
        /// Additional custom data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            title: String,
            options: [PostThreadsIdPollRequestOptionsItem],
            expiresAt: Date? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.title = title
            self.options = options
            self.expiresAt = expiresAt
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.title = try container.decode(String.self, forKey: .title)
            self.options = try container.decode([PostThreadsIdPollRequestOptionsItem].self, forKey: .options)
            self.expiresAt = try container.decodeIfPresent(Date.self, forKey: .expiresAt)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.title, forKey: .title)
            try container.encode(self.options, forKey: .options)
            try container.encodeIfPresent(self.expiresAt, forKey: .expiresAt)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case title
            case options
            case expiresAt
            case extendedData
        }
    }
}