import Foundation

extension Requests {
    public struct PatchThreadsIdPollRequest: Codable, Hashable, Sendable {
        /// Poll question/title
        public let title: String?
        /// Close the poll
        public let closed: Bool?
        /// Optional expiration time
        public let expiresAt: Date?
        /// Additional custom data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            title: String? = nil,
            closed: Bool? = nil,
            expiresAt: Date? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.title = title
            self.closed = closed
            self.expiresAt = expiresAt
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.closed = try container.decodeIfPresent(Bool.self, forKey: .closed)
            self.expiresAt = try container.decodeIfPresent(Date.self, forKey: .expiresAt)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encodeIfPresent(self.closed, forKey: .closed)
            try container.encodeIfPresent(self.expiresAt, forKey: .expiresAt)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case title
            case closed
            case expiresAt
            case extendedData
        }
    }
}