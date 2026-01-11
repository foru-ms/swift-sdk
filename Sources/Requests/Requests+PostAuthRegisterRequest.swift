import Foundation

extension Requests {
    public struct PostAuthRegisterRequest: Codable, Hashable, Sendable {
        /// Username
        public let username: String
        /// Email
        public let email: String
        /// Display Name
        public let displayName: String?
        /// Password (min 8 chars)
        public let password: String
        /// Roles
        public let roles: [String]?
        /// Bio
        public let bio: String?
        /// Extended data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            username: String,
            email: String,
            displayName: String? = nil,
            password: String,
            roles: [String]? = nil,
            bio: String? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.username = username
            self.email = email
            self.displayName = displayName
            self.password = password
            self.roles = roles
            self.bio = bio
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.username = try container.decode(String.self, forKey: .username)
            self.email = try container.decode(String.self, forKey: .email)
            self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
            self.password = try container.decode(String.self, forKey: .password)
            self.roles = try container.decodeIfPresent([String].self, forKey: .roles)
            self.bio = try container.decodeIfPresent(String.self, forKey: .bio)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.username, forKey: .username)
            try container.encode(self.email, forKey: .email)
            try container.encodeIfPresent(self.displayName, forKey: .displayName)
            try container.encode(self.password, forKey: .password)
            try container.encodeIfPresent(self.roles, forKey: .roles)
            try container.encodeIfPresent(self.bio, forKey: .bio)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case username
            case email
            case displayName
            case password
            case roles
            case bio
            case extendedData
        }
    }
}