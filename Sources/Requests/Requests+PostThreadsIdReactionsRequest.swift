import Foundation

extension Requests {
    public struct PostThreadsIdReactionsRequest: Codable, Hashable, Sendable {
        /// Type of reaction
        public let type: PostThreadsIdReactionsRequestType
        /// User ID (required for API key auth, ignored for JWT auth)
        public let userId: String?
        /// Additional custom data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            type: PostThreadsIdReactionsRequestType,
            userId: String? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.type = type
            self.userId = userId
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.type = try container.decode(PostThreadsIdReactionsRequestType.self, forKey: .type)
            self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encodeIfPresent(self.userId, forKey: .userId)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case userId
            case extendedData
        }
    }
}