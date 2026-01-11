import Foundation

public final class NotificationsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllNotifications(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetNotificationsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/notifications",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetNotificationsResponse.self
        )
    }

    public func createANotification(request: Requests.PostNotificationsRequest, requestOptions: RequestOptions? = nil) async throws -> PostNotificationsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/notifications",
            body: request,
            requestOptions: requestOptions,
            responseType: PostNotificationsResponse.self
        )
    }

    public func getANotification(id: String, requestOptions: RequestOptions? = nil) async throws -> GetNotificationsIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/notifications/\(id)",
            requestOptions: requestOptions,
            responseType: GetNotificationsIdResponse.self
        )
    }

    public func deleteANotification(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteNotificationsIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/notifications/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteNotificationsIdResponse.self
        )
    }

    public func updateANotification(id: String, request: Requests.PatchNotificationsIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchNotificationsIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/notifications/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchNotificationsIdResponse.self
        )
    }
}