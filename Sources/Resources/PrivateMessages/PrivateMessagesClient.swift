import Foundation

public final class PrivateMessagesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllPrivateMessages(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetPrivateMessagesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/private-messages",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetPrivateMessagesResponse.self
        )
    }

    public func createAPrivateMessage(request: Requests.PostPrivateMessagesRequest, requestOptions: RequestOptions? = nil) async throws -> PostPrivateMessagesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/private-messages",
            body: request,
            requestOptions: requestOptions,
            responseType: PostPrivateMessagesResponse.self
        )
    }

    public func getAPrivateMessage(id: String, requestOptions: RequestOptions? = nil) async throws -> GetPrivateMessagesIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/private-messages/\(id)",
            requestOptions: requestOptions,
            responseType: GetPrivateMessagesIdResponse.self
        )
    }

    public func deleteAPrivateMessage(id: String, requestOptions: RequestOptions? = nil) async throws -> DeletePrivateMessagesIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/private-messages/\(id)",
            requestOptions: requestOptions,
            responseType: DeletePrivateMessagesIdResponse.self
        )
    }

    public func listPrivateMessageReplies(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetPrivateMessagesIdRepliesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/private-messages/\(id)/replies",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetPrivateMessagesIdRepliesResponse.self
        )
    }

    public func createAReplyInPrivateMessage(id: String, request: Requests.PostPrivateMessagesIdRepliesRequest, requestOptions: RequestOptions? = nil) async throws -> PostPrivateMessagesIdRepliesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/private-messages/\(id)/replies",
            body: request,
            requestOptions: requestOptions,
            responseType: PostPrivateMessagesIdRepliesResponse.self
        )
    }

    public func getAReplyFromPrivateMessage(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetPrivateMessagesIdRepliesSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/private-messages/\(id)/replies/\(subId)",
            requestOptions: requestOptions,
            responseType: GetPrivateMessagesIdRepliesSubIdResponse.self
        )
    }

    public func deleteAReplyFromPrivateMessage(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeletePrivateMessagesIdRepliesSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/private-messages/\(id)/replies/\(subId)",
            requestOptions: requestOptions,
            responseType: DeletePrivateMessagesIdRepliesSubIdResponse.self
        )
    }
}