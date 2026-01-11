import Foundation

extension Requests {
    public struct PatchSsoIdRequest: Codable, Hashable, Sendable {
        /// Provider name
        public let name: String?
        /// Email domain to match
        public let domain: String?
        public let clientId: String?
        public let clientSecret: String?
        public let issuer: String?
        public let authorizationEndpoint: String?
        public let tokenEndpoint: String?
        public let userInfoEndpoint: String?
        /// Enable/disable provider
        public let active: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String? = nil,
            domain: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            issuer: String? = nil,
            authorizationEndpoint: String? = nil,
            tokenEndpoint: String? = nil,
            userInfoEndpoint: String? = nil,
            active: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.domain = domain
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.issuer = issuer
            self.authorizationEndpoint = authorizationEndpoint
            self.tokenEndpoint = tokenEndpoint
            self.userInfoEndpoint = userInfoEndpoint
            self.active = active
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.domain = try container.decodeIfPresent(String.self, forKey: .domain)
            self.clientId = try container.decodeIfPresent(String.self, forKey: .clientId)
            self.clientSecret = try container.decodeIfPresent(String.self, forKey: .clientSecret)
            self.issuer = try container.decodeIfPresent(String.self, forKey: .issuer)
            self.authorizationEndpoint = try container.decodeIfPresent(String.self, forKey: .authorizationEndpoint)
            self.tokenEndpoint = try container.decodeIfPresent(String.self, forKey: .tokenEndpoint)
            self.userInfoEndpoint = try container.decodeIfPresent(String.self, forKey: .userInfoEndpoint)
            self.active = try container.decodeIfPresent(Bool.self, forKey: .active)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.domain, forKey: .domain)
            try container.encodeIfPresent(self.clientId, forKey: .clientId)
            try container.encodeIfPresent(self.clientSecret, forKey: .clientSecret)
            try container.encodeIfPresent(self.issuer, forKey: .issuer)
            try container.encodeIfPresent(self.authorizationEndpoint, forKey: .authorizationEndpoint)
            try container.encodeIfPresent(self.tokenEndpoint, forKey: .tokenEndpoint)
            try container.encodeIfPresent(self.userInfoEndpoint, forKey: .userInfoEndpoint)
            try container.encodeIfPresent(self.active, forKey: .active)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case name
            case domain
            case clientId
            case clientSecret
            case issuer
            case authorizationEndpoint
            case tokenEndpoint
            case userInfoEndpoint
            case active
        }
    }
}