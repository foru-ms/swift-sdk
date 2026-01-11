import Foundation

public struct PatchUsersIdResponseData: Codable, Hashable, Sendable {
    public let id: String
    public let username: String
    /// Display name
    public let displayName: Nullable<String>
    /// User bio
    public let bio: Nullable<String>
    /// Forum signature
    public let signature: Nullable<String>
    /// User website URL
    public let url: Nullable<String>
    /// Total posts by user
    public let postsCount: Int?
    /// Total threads by user
    public let threadsCount: Int?
    /// Online status
    public let isOnline: Nullable<Bool>
    /// Last activity timestamp
    public let lastSeenAt: Nullable<String>
    /// User roles
    public let roles: [PatchUsersIdResponseDataRolesItem]?
    /// Custom user data
    public let extendedData: Nullable<[String: JSONValue]>
    /// Account creation timestamp
    public let createdAt: String
    /// Profile last update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        username: String,
        displayName: Nullable<String>,
        bio: Nullable<String>,
        signature: Nullable<String>,
        url: Nullable<String>,
        postsCount: Int? = nil,
        threadsCount: Int? = nil,
        isOnline: Nullable<Bool>,
        lastSeenAt: Nullable<String>,
        roles: [PatchUsersIdResponseDataRolesItem]? = nil,
        extendedData: Nullable<[String: JSONValue]>,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.username = username
        self.displayName = displayName
        self.bio = bio
        self.signature = signature
        self.url = url
        self.postsCount = postsCount
        self.threadsCount = threadsCount
        self.isOnline = isOnline
        self.lastSeenAt = lastSeenAt
        self.roles = roles
        self.extendedData = extendedData
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.username = try container.decode(String.self, forKey: .username)
        self.displayName = try container.decode(Nullable<String>.self, forKey: .displayName)
        self.bio = try container.decode(Nullable<String>.self, forKey: .bio)
        self.signature = try container.decode(Nullable<String>.self, forKey: .signature)
        self.url = try container.decode(Nullable<String>.self, forKey: .url)
        self.postsCount = try container.decodeIfPresent(Int.self, forKey: .postsCount)
        self.threadsCount = try container.decodeIfPresent(Int.self, forKey: .threadsCount)
        self.isOnline = try container.decode(Nullable<Bool>.self, forKey: .isOnline)
        self.lastSeenAt = try container.decode(Nullable<String>.self, forKey: .lastSeenAt)
        self.roles = try container.decodeIfPresent([PatchUsersIdResponseDataRolesItem].self, forKey: .roles)
        self.extendedData = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .extendedData)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.username, forKey: .username)
        try container.encode(self.displayName, forKey: .displayName)
        try container.encode(self.bio, forKey: .bio)
        try container.encode(self.signature, forKey: .signature)
        try container.encode(self.url, forKey: .url)
        try container.encodeIfPresent(self.postsCount, forKey: .postsCount)
        try container.encodeIfPresent(self.threadsCount, forKey: .threadsCount)
        try container.encode(self.isOnline, forKey: .isOnline)
        try container.encode(self.lastSeenAt, forKey: .lastSeenAt)
        try container.encodeIfPresent(self.roles, forKey: .roles)
        try container.encode(self.extendedData, forKey: .extendedData)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case username
        case displayName
        case bio
        case signature
        case url
        case postsCount
        case threadsCount
        case isOnline
        case lastSeenAt
        case roles
        case extendedData
        case createdAt
        case updatedAt
    }
}