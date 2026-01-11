import Foundation

/// Filter by notification status
public enum NotificationListStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case read
    case unread
    case dismissed
    case archived
}