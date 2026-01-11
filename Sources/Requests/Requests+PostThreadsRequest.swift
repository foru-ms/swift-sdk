import Foundation

extension Requests {
    public struct PostThreadsRequest: Codable, Hashable, Sendable {
        /// Thread title
        public let title: String
        /// Thread content (Markdown supported)
        public let body: String
        /// Author user ID (required for API key auth, ignored for JWT auth)
        public let userId: String?
        /// List of tag slugs, names, or IDs to attach
        public let tags: [String]?
        /// Poll data
        public let poll: PostThreadsRequestPoll?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            title: String,
            body: String,
            userId: String? = nil,
            tags: [String]? = nil,
            poll: PostThreadsRequestPoll? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.title = title
            self.body = body
            self.userId = userId
            self.tags = tags
            self.poll = poll
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.title = try container.decode(String.self, forKey: .title)
            self.body = try container.decode(String.self, forKey: .body)
            self.userId = try container.decodeIfPresent(String.self, forKey: .userId)
            self.tags = try container.decodeIfPresent([String].self, forKey: .tags)
            self.poll = try container.decodeIfPresent(PostThreadsRequestPoll.self, forKey: .poll)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.title, forKey: .title)
            try container.encode(self.body, forKey: .body)
            try container.encodeIfPresent(self.userId, forKey: .userId)
            try container.encodeIfPresent(self.tags, forKey: .tags)
            try container.encodeIfPresent(self.poll, forKey: .poll)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case title
            case body
            case userId
            case tags
            case poll
        }
    }
}