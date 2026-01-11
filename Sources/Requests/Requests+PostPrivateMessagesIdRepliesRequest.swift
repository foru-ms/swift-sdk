import Foundation

extension Requests {
    public struct PostPrivateMessagesIdRepliesRequest: Codable, Hashable, Sendable {
        /// Recipient User ID
        public let recipientId: String
        /// Sender user ID (required for API key auth, ignored for JWT auth)
        public let senderId: String?
        /// Message title (optional for replies)
        public let title: String?
        /// Message content
        public let body: String
        /// Parent Message ID (for replies)
        public let parentId: String?
        /// Extended data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            recipientId: String,
            senderId: String? = nil,
            title: String? = nil,
            body: String,
            parentId: String? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.recipientId = recipientId
            self.senderId = senderId
            self.title = title
            self.body = body
            self.parentId = parentId
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.recipientId = try container.decode(String.self, forKey: .recipientId)
            self.senderId = try container.decodeIfPresent(String.self, forKey: .senderId)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.body = try container.decode(String.self, forKey: .body)
            self.parentId = try container.decodeIfPresent(String.self, forKey: .parentId)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.recipientId, forKey: .recipientId)
            try container.encodeIfPresent(self.senderId, forKey: .senderId)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encode(self.body, forKey: .body)
            try container.encodeIfPresent(self.parentId, forKey: .parentId)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case recipientId
            case senderId
            case title
            case body
            case parentId
            case extendedData
        }
    }
}