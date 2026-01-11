import Foundation

/// Filter by interaction type
public enum PostListType: String, Codable, Hashable, CaseIterable, Sendable {
    case created
    case liked
    case disliked
    case upvoted
    case downvoted
}