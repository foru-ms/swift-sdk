import Foundation

extension Requests {
    public struct PostAuthResetPasswordRequest: Codable, Hashable, Sendable {
        /// New Password (min 8 chars)
        public let password: String
        /// Old Password (for change password)
        public let oldPassword: String?
        /// Email (required if using oldPassword)
        public let email: String?
        /// Reset Token
        public let token: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            password: String,
            oldPassword: String? = nil,
            email: String? = nil,
            token: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.password = password
            self.oldPassword = oldPassword
            self.email = email
            self.token = token
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.password = try container.decode(String.self, forKey: .password)
            self.oldPassword = try container.decodeIfPresent(String.self, forKey: .oldPassword)
            self.email = try container.decodeIfPresent(String.self, forKey: .email)
            self.token = try container.decodeIfPresent(String.self, forKey: .token)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.password, forKey: .password)
            try container.encodeIfPresent(self.oldPassword, forKey: .oldPassword)
            try container.encodeIfPresent(self.email, forKey: .email)
            try container.encodeIfPresent(self.token, forKey: .token)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case password
            case oldPassword
            case email
            case token
        }
    }
}