import Foundation

public final class TagsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllTags(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetTagsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/tags",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetTagsResponse.self
        )
    }

    public func createATag(request: Requests.PostTagsRequest, requestOptions: RequestOptions? = nil) async throws -> PostTagsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/tags",
            body: request,
            requestOptions: requestOptions,
            responseType: PostTagsResponse.self
        )
    }

    public func getATag(id: String, requestOptions: RequestOptions? = nil) async throws -> GetTagsIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/tags/\(id)",
            requestOptions: requestOptions,
            responseType: GetTagsIdResponse.self
        )
    }

    public func deleteATag(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteTagsIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/tags/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteTagsIdResponse.self
        )
    }

    public func updateATag(id: String, request: Requests.PatchTagsIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchTagsIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/tags/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchTagsIdResponse.self
        )
    }

    public func listTagSubscribers(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetTagsIdSubscribersResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/tags/\(id)/subscribers",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetTagsIdSubscribersResponse.self
        )
    }

    public func getASubscriberFromTag(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetTagsIdSubscribersSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/tags/\(id)/subscribers/\(subId)",
            requestOptions: requestOptions,
            responseType: GetTagsIdSubscribersSubIdResponse.self
        )
    }

    public func deleteASubscriberFromTag(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteTagsIdSubscribersSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/tags/\(id)/subscribers/\(subId)",
            requestOptions: requestOptions,
            responseType: DeleteTagsIdSubscribersSubIdResponse.self
        )
    }
}