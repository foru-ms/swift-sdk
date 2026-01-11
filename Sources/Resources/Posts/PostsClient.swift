import Foundation

public final class PostsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllPosts(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetPostsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/posts",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetPostsResponse.self
        )
    }

    public func createAPost(request: Requests.PostPostsRequest, requestOptions: RequestOptions? = nil) async throws -> PostPostsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/posts",
            body: request,
            requestOptions: requestOptions,
            responseType: PostPostsResponse.self
        )
    }

    public func getAPost(id: String, requestOptions: RequestOptions? = nil) async throws -> GetPostsIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/posts/\(id)",
            requestOptions: requestOptions,
            responseType: GetPostsIdResponse.self
        )
    }

    public func deleteAPost(id: String, requestOptions: RequestOptions? = nil) async throws -> DeletePostsIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/posts/\(id)",
            requestOptions: requestOptions,
            responseType: DeletePostsIdResponse.self
        )
    }

    public func updateAPost(id: String, request: Requests.PatchPostsIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchPostsIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/posts/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchPostsIdResponse.self
        )
    }

    public func listPostReactions(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetPostsIdReactionsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/posts/\(id)/reactions",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetPostsIdReactionsResponse.self
        )
    }

    public func createAReactionInPost(id: String, request: Requests.PostPostsIdReactionsRequest, requestOptions: RequestOptions? = nil) async throws -> PostPostsIdReactionsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/posts/\(id)/reactions",
            body: request,
            requestOptions: requestOptions,
            responseType: PostPostsIdReactionsResponse.self
        )
    }

    /// Removes the authenticated user's reaction. No subId needed.
    ///
    /// - Parameter id: Post ID
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func removeYourReactionFromPost(id: String, requestOptions: RequestOptions? = nil) async throws -> DeletePostsIdReactionsResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/posts/\(id)/reactions",
            requestOptions: requestOptions,
            responseType: DeletePostsIdReactionsResponse.self
        )
    }

    public func getAReactionFromPost(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetPostsIdReactionsSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/posts/\(id)/reactions/\(subId)",
            requestOptions: requestOptions,
            responseType: GetPostsIdReactionsSubIdResponse.self
        )
    }

    public func deleteAReactionFromPost(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeletePostsIdReactionsSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/posts/\(id)/reactions/\(subId)",
            requestOptions: requestOptions,
            responseType: DeletePostsIdReactionsSubIdResponse.self
        )
    }

    public func listPostPosts(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetPostsIdPostsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/posts/\(id)/posts",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetPostsIdPostsResponse.self
        )
    }

    public func getAPostFromPost(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetPostsIdPostsSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/posts/\(id)/posts/\(subId)",
            requestOptions: requestOptions,
            responseType: GetPostsIdPostsSubIdResponse.self
        )
    }

    public func deleteAPostFromPost(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeletePostsIdPostsSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/posts/\(id)/posts/\(subId)",
            requestOptions: requestOptions,
            responseType: DeletePostsIdPostsSubIdResponse.self
        )
    }
}