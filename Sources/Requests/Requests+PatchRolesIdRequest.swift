import Foundation

extension Requests {
    public struct PatchRolesIdRequest: Codable, Hashable, Sendable {
        /// Role name
        public let name: String?
        /// Role slug (unique identifier)
        public let slug: String?
        /// Role description
        public let description: String?
        /// Role color hex
        public let color: String?
        /// Extended data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String? = nil,
            slug: String? = nil,
            description: String? = nil,
            color: String? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.slug = slug
            self.description = description
            self.color = color
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.slug = try container.decodeIfPresent(String.self, forKey: .slug)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.color = try container.decodeIfPresent(String.self, forKey: .color)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.slug, forKey: .slug)
            try container.encodeIfPresent(self.description, forKey: .description)
            try container.encodeIfPresent(self.color, forKey: .color)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case name
            case slug
            case description
            case color
            case extendedData
        }
    }
}