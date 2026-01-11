import Foundation

/// Notification status
public enum NotificationUpdateStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case read
    case unread
    case dismissed
    case archived
}