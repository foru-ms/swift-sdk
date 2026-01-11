import Foundation

extension Requests {
    public struct PatchNotificationsIdRequest: Codable, Hashable, Sendable {
        /// Notification status
        public let status: PatchNotificationsIdRequestStatus?
        /// Update extended data
        public let extendedData: [String: JSONValue]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            status: PatchNotificationsIdRequestStatus? = nil,
            extendedData: [String: JSONValue]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.status = status
            self.extendedData = extendedData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.status = try container.decodeIfPresent(PatchNotificationsIdRequestStatus.self, forKey: .status)
            self.extendedData = try container.decodeIfPresent([String: JSONValue].self, forKey: .extendedData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeIfPresent(self.extendedData, forKey: .extendedData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case status
            case extendedData
        }
    }
}