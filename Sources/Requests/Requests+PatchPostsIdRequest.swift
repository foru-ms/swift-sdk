import Foundation

extension Requests {
    public struct PatchPostsIdRequest: Codable, Hashable, Sendable {
        /// Updated post content
        public let body: String?
        /// Move post to another thread
        public let threadId: String?
        /// Change parent post
        public let parentId: String?
        /// Update extended data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            body: String? = nil,
            threadId: String? = nil,
            parentId: String? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.body = body
            self.threadId = threadId
            self.parentId = parentId
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.body = try container.decodeIfPresent(String.self, forKey: .body)
            self.threadId = try container.decodeIfPresent(String.self, forKey: .threadId)
            self.parentId = try container.decodeIfPresent(String.self, forKey: .parentId)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.body, forKey: .body)
            try container.encodeIfPresent(self.threadId, forKey: .threadId)
            try container.encodeIfPresent(self.parentId, forKey: .parentId)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case body
            case threadId
            case parentId
            case extendedData
        }
    }
}