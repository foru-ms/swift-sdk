import Foundation

extension Requests {
    public struct PatchIntegrationsIdRequest: Codable, Hashable, Sendable {
        /// Integration name
        public let name: String?
        /// JSON configuration (merged with existing)
        public let config: [String: JSONValue]?
        /// Enable/disable integration
        public let active: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String? = nil,
            config: [String: JSONValue]? = nil,
            active: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.config = config
            self.active = active
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.config = try container.decodeIfPresent([String: JSONValue].self, forKey: .config)
            self.active = try container.decodeIfPresent(Bool.self, forKey: .active)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.config, forKey: .config)
            try container.encodeIfPresent(self.active, forKey: .active)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case name
            case config
            case active
        }
    }
}