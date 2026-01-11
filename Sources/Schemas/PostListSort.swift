import Foundation

/// Sort posts by creation time
public enum PostListSort: String, Codable, Hashable, CaseIterable, Sendable {
    case newest
    case oldest
}