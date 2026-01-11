import Foundation

/// Notification status
public enum PatchNotificationsIdRequestStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case read
    case unread
    case dismissed
    case archived
}