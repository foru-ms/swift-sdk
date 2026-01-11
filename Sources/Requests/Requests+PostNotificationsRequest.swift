import Foundation

extension Requests {
    public struct PostNotificationsRequest: Codable, Hashable, Sendable {
        /// Target user ID to receive notification (maps to userId)
        public let userId: String
        /// User ID who triggered the notification (optional, defaults to authenticated user)
        public let notifierId: String?
        /// Notification type (e.g. mention, reply, follow)
        public let type: String
        /// Notification text content
        public let description: String?
        /// Related thread ID
        public let threadId: String?
        /// Related post ID
        public let postId: String?
        /// Related private message ID
        public let privateMessageId: String?
        /// Initial notification status
        public let status: PostNotificationsRequestStatus?
        /// Additional notification data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            userId: String,
            notifierId: String? = nil,
            type: String,
            description: String? = nil,
            threadId: String? = nil,
            postId: String? = nil,
            privateMessageId: String? = nil,
            status: PostNotificationsRequestStatus? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.userId = userId
            self.notifierId = notifierId
            self.type = type
            self.description = description
            self.threadId = threadId
            self.postId = postId
            self.privateMessageId = privateMessageId
            self.status = status
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.userId = try container.decode(String.self, forKey: .userId)
            self.notifierId = try container.decodeIfPresent(String.self, forKey: .notifierId)
            self.type = try container.decode(String.self, forKey: .type)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.threadId = try container.decodeIfPresent(String.self, forKey: .threadId)
            self.postId = try container.decodeIfPresent(String.self, forKey: .postId)
            self.privateMessageId = try container.decodeIfPresent(String.self, forKey: .privateMessageId)
            self.status = try container.decodeIfPresent(PostNotificationsRequestStatus.self, forKey: .status)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.userId, forKey: .userId)
            try container.encodeIfPresent(self.notifierId, forKey: .notifierId)
            try container.encode(self.type, forKey: .type)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.threadId, forKey: .threadId)
            try container.encodeIfPresent(self.postId, forKey: .postId)
            try container.encodeIfPresent(self.privateMessageId, forKey: .privateMessageId)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case userId
            case notifierId
            case type
            case description
            case threadId
            case postId
            case privateMessageId
            case status
            case extendedData
        }
    }
}