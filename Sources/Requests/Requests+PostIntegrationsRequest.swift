import Foundation

extension Requests {
    public struct PostIntegrationsRequest: Codable, Hashable, Sendable {
        /// Integration type (e.g. slack, discord)
        public let type: String
        /// JSON configuration
        public let config: [String: JSONValue]
        public let enabled: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            type: String,
            config: [String: JSONValue],
            enabled: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.type = type
            self.config = config
            self.enabled = enabled
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.type = try container.decode(String.self, forKey: .type)
            self.config = try container.decode([String: JSONValue].self, forKey: .config)
            self.enabled = try container.decodeIfPresent(Bool.self, forKey: .enabled)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.type, forKey: .type)
            try container.encode(self.config, forKey: .config)
            try container.encodeIfPresent(self.enabled, forKey: .enabled)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case type
            case config
            case enabled
        }
    }
}