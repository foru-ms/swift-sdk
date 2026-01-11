import Foundation

public final class ThreadsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllThreads(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetThreadsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetThreadsResponse.self
        )
    }

    public func createAThread(request: Requests.PostThreadsRequest, requestOptions: RequestOptions? = nil) async throws -> PostThreadsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/threads",
            body: request,
            requestOptions: requestOptions,
            responseType: PostThreadsResponse.self
        )
    }

    public func getAThread(id: String, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)",
            requestOptions: requestOptions,
            responseType: GetThreadsIdResponse.self
        )
    }

    public func deleteAThread(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteThreadsIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/threads/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteThreadsIdResponse.self
        )
    }

    public func updateAThread(id: String, request: Requests.PatchThreadsIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchThreadsIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/threads/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchThreadsIdResponse.self
        )
    }

    public func listThreadPosts(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdPostsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)/posts",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetThreadsIdPostsResponse.self
        )
    }

    public func getAPostFromThread(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdPostsSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)/posts/\(subId)",
            requestOptions: requestOptions,
            responseType: GetThreadsIdPostsSubIdResponse.self
        )
    }

    public func deleteAPostFromThread(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteThreadsIdPostsSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/threads/\(id)/posts/\(subId)",
            requestOptions: requestOptions,
            responseType: DeleteThreadsIdPostsSubIdResponse.self
        )
    }

    public func listThreadReactions(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdReactionsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)/reactions",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetThreadsIdReactionsResponse.self
        )
    }

    public func createAReactionInThread(id: String, request: Requests.PostThreadsIdReactionsRequest, requestOptions: RequestOptions? = nil) async throws -> PostThreadsIdReactionsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/threads/\(id)/reactions",
            body: request,
            requestOptions: requestOptions,
            responseType: PostThreadsIdReactionsResponse.self
        )
    }

    /// Removes the authenticated user's reaction. No subId needed.
    ///
    /// - Parameter id: Thread ID
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func removeYourReactionFromThread(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteThreadsIdReactionsResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/threads/\(id)/reactions",
            requestOptions: requestOptions,
            responseType: DeleteThreadsIdReactionsResponse.self
        )
    }

    public func getAReactionFromThread(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdReactionsSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)/reactions/\(subId)",
            requestOptions: requestOptions,
            responseType: GetThreadsIdReactionsSubIdResponse.self
        )
    }

    public func deleteAReactionFromThread(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteThreadsIdReactionsSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/threads/\(id)/reactions/\(subId)",
            requestOptions: requestOptions,
            responseType: DeleteThreadsIdReactionsSubIdResponse.self
        )
    }

    public func listThreadSubscribers(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdSubscribersResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)/subscribers",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetThreadsIdSubscribersResponse.self
        )
    }

    public func getASubscriberFromThread(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdSubscribersSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)/subscribers/\(subId)",
            requestOptions: requestOptions,
            responseType: GetThreadsIdSubscribersSubIdResponse.self
        )
    }

    public func deleteASubscriberFromThread(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteThreadsIdSubscribersSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/threads/\(id)/subscribers/\(subId)",
            requestOptions: requestOptions,
            responseType: DeleteThreadsIdSubscribersSubIdResponse.self
        )
    }

    public func getThreadPoll(id: String, requestOptions: RequestOptions? = nil) async throws -> GetThreadsIdPollResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/threads/\(id)/poll",
            requestOptions: requestOptions,
            responseType: GetThreadsIdPollResponse.self
        )
    }

    public func createThreadPoll(id: String, request: Requests.PostThreadsIdPollRequest, requestOptions: RequestOptions? = nil) async throws -> PostThreadsIdPollResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/threads/\(id)/poll",
            body: request,
            requestOptions: requestOptions,
            responseType: PostThreadsIdPollResponse.self
        )
    }

    public func updateThreadPoll(id: String, request: Requests.PatchThreadsIdPollRequest, requestOptions: RequestOptions? = nil) async throws -> PatchThreadsIdPollResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/threads/\(id)/poll",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchThreadsIdPollResponse.self
        )
    }
}