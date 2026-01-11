import Foundation

/// Initial notification status
public enum NotificationCreateStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case read
    case unread
    case dismissed
    case archived
}