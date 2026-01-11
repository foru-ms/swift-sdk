import Foundation

extension Requests {
    public struct PostPostsRequest: Codable, Hashable, Sendable {
        /// Thread ID to post in
        public let threadId: String
        /// Post content (Markdown supported)
        public let body: String
        /// Author user ID (required for API key auth, ignored for JWT auth)
        public let userId: String?
        /// Parent post ID for threading
        public let parentId: String?
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            threadId: String,
            body: String,
            userId: String? = nil,
            parentId: String? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.threadId = threadId
            self.body = body
            self.userId = userId
            self.parentId = parentId
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.threadId = try container.decode(String.self, forKey: .threadId)
            self.body = try container.decode(String.self, forKey: .body)
            self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
            self.parentId = try container.decodeIfPresent(String.self, forKey: .parentId)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.threadId, forKey: .threadId)
            try container.encode(self.body, forKey: .body)
            try container.encodeIfPresent(self.userId, forKey: .userId)
            try container.encodeIfPresent(self.parentId, forKey: .parentId)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case threadId
            case body
            case userId
            case parentId
            case extendedData
        }
    }
}