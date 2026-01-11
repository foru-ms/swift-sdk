import Foundation

extension Requests {
    public struct PostSsoRequest: Codable, Hashable, Sendable {
        /// Provider name (e.g. Google)
        public let name: String
        public let clientId: String
        public let clientSecret: String
        public let issuer: String
        public let authorizationEndpoint: String
        public let tokenEndpoint: String
        public let userInfoEndpoint: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String,
            clientId: String,
            clientSecret: String,
            issuer: String,
            authorizationEndpoint: String,
            tokenEndpoint: String,
            userInfoEndpoint: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.issuer = issuer
            self.authorizationEndpoint = authorizationEndpoint
            self.tokenEndpoint = tokenEndpoint
            self.userInfoEndpoint = userInfoEndpoint
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decode(String.self, forKey: .name)
            self.clientId = try container.decode(String.self, forKey: .clientId)
            self.clientSecret = try container.decode(String.self, forKey: .clientSecret)
            self.issuer = try container.decode(String.self, forKey: .issuer)
            self.authorizationEndpoint = try container.decode(String.self, forKey: .authorizationEndpoint)
            self.tokenEndpoint = try container.decode(String.self, forKey: .tokenEndpoint)
            self.userInfoEndpoint = try container.decode(String.self, forKey: .userInfoEndpoint)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.name, forKey: .name)
            try container.encode(self.clientId, forKey: .clientId)
            try container.encode(self.clientSecret, forKey: .clientSecret)
            try container.encode(self.issuer, forKey: .issuer)
            try container.encode(self.authorizationEndpoint, forKey: .authorizationEndpoint)
            try container.encode(self.tokenEndpoint, forKey: .tokenEndpoint)
            try container.encode(self.userInfoEndpoint, forKey: .userInfoEndpoint)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case name
            case clientId
            case clientSecret
            case issuer
            case authorizationEndpoint
            case tokenEndpoint
            case userInfoEndpoint
        }
    }
}