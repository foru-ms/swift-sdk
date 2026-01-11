import Foundation

/// Sort by creation date
public enum UserListSort: String, Codable, Hashable, CaseIterable, Sendable {
    case newest
    case oldest
}