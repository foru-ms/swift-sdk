import Foundation

public struct ReportList: Codable, Hashable, Sendable {
    /// Items per page (max 75)
    public let limit: Double?
    /// Cursor for pagination
    public let cursor: String?
    /// Filter by status
    public let status: String?
    /// Filter by reporter ID
    public let reporterId: String?
    /// Filter by reported user ID
    public let reportedId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        limit: Double? = nil,
        cursor: String? = nil,
        status: String? = nil,
        reporterId: String? = nil,
        reportedId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.limit = limit
        self.cursor = cursor
        self.status = status
        self.reporterId = reporterId
        self.reportedId = reportedId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.limit = try container.decodeIfPresent(Double.self, forKey: .limit)
        self.cursor = try container.decodeIfPresent(String.self, forKey: .cursor)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.reporterId = try container.decodeIfPresent(String.self, forKey: .reporterId)
        self.reportedId = try container.decodeIfPresent(String.self, forKey: .reportedId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.limit, forKey: .limit)
        try container.encodeIfPresent(self.cursor, forKey: .cursor)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.reporterId, forKey: .reporterId)
        try container.encodeIfPresent(self.reportedId, forKey: .reportedId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case limit
        case cursor
        case status
        case reporterId
        case reportedId
    }
}