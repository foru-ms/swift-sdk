import Foundation

/// Type of reaction
public enum PostThreadsIdReactionsRequestType: String, Codable, Hashable, CaseIterable, Sendable {
    case like = "LIKE"
    case dislike = "DISLIKE"
    case upvote = "UPVOTE"
    case downvote = "DOWNVOTE"
}