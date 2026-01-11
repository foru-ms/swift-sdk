import Foundation

extension Requests {
    public struct PatchThreadsIdRequest: Codable, Hashable, Sendable {
        /// New title
        public let title: String?
        /// New content
        public let body: String?
        /// Lock/unlock thread
        public let locked: Bool?
        /// Pin/unpin thread
        public let pinned: Bool?
        /// Update tags by slug, name, or ID
        public let tags: [String]?
        /// Update extended data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            title: String? = nil,
            body: String? = nil,
            locked: Bool? = nil,
            pinned: Bool? = nil,
            tags: [String]? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.title = title
            self.body = body
            self.locked = locked
            self.pinned = pinned
            self.tags = tags
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.body = try container.decodeIfPresent(String.self, forKey: .body)
            self.locked = try container.decodeIfPresent(Bool.self, forKey: .locked)
            self.pinned = try container.decodeIfPresent(Bool.self, forKey: .pinned)
            self.tags = try container.decodeIfPresent([String].self, forKey: .tags)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encodeIfPresent(self.body, forKey: .body)
            try container.encodeIfPresent(self.locked, forKey: .locked)
            try container.encodeIfPresent(self.pinned, forKey: .pinned)
            try container.encodeIfPresent(self.tags, forKey: .tags)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case title
            case body
            case locked
            case pinned
            case tags
            case extendedData
        }
    }
}