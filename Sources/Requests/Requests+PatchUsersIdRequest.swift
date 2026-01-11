import Foundation

extension Requests {
    public struct PatchUsersIdRequest: Codable, Hashable, Sendable {
        /// Display name
        public let displayName: String?
        /// User bio
        public let bio: String?
        /// Forum signature
        public let signature: String?
        /// Username (letters, numbers, underscores, hyphens)
        public let username: String?
        /// Email address
        public let email: String?
        /// New password
        public let password: String?
        /// Website URL
        public let url: String?
        /// Extended data
        public let extendedData: [String: JSONValue]?
        /// Role slugs (admin only)
        public let roles: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            displayName: String? = nil,
            bio: String? = nil,
            signature: String? = nil,
            username: String? = nil,
            email: String? = nil,
            password: String? = nil,
            url: String? = nil,
            extendedData: [String: JSONValue]? = nil,
            roles: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.displayName = displayName
            self.bio = bio
            self.signature = signature
            self.username = username
            self.email = email
            self.password = password
            self.url = url
            self.extendedData = extendedData
            self.roles = roles
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
            self.bio = try container.decodeIfPresent(String.self, forKey: .bio)
            self.signature = try container.decodeIfPresent(String.self, forKey: .signature)
            self.username = try container.decodeIfPresent(String.self, forKey: .username)
            self.email = try container.decodeIfPresent(String.self, forKey: .email)
            self.password = try container.decodeIfPresent(String.self, forKey: .password)
            self.url = try container.decodeIfPresent(String.self, forKey: .url)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.roles = try container.decodeIfPresent([String].self, forKey: .roles)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.displayName, forKey: .displayName)
            try container.encodeIfPresent(self.bio, forKey: .bio)
            try container.encodeIfPresent(self.signature, forKey: .signature)
            try container.encodeIfPresent(self.username, forKey: .username)
            try container.encodeIfPresent(self.email, forKey: .email)
            try container.encodeIfPresent(self.password, forKey: .password)
            try container.encodeIfPresent(self.url, forKey: .url)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
            try container.encodeIfPresent(self.roles, forKey: .roles)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case displayName
            case bio
            case signature
            case username
            case email
            case password
            case url
            case extendedData
            case roles
        }
    }
}