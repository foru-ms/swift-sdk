import Foundation

/// Sort criteria
public enum ThreadListSort: String, Codable, Hashable, CaseIterable, Sendable {
    case newest
    case oldest
    case activity
}