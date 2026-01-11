import Foundation

public final class SsOsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllSsOs(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetSsoResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/sso",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetSsoResponse.self
        )
    }

    public func createAnSso(request: Requests.PostSsoRequest, requestOptions: RequestOptions? = nil) async throws -> PostSsoResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/sso",
            body: request,
            requestOptions: requestOptions,
            responseType: PostSsoResponse.self
        )
    }

    public func getAnSso(id: String, requestOptions: RequestOptions? = nil) async throws -> GetSsoIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/sso/\(id)",
            requestOptions: requestOptions,
            responseType: GetSsoIdResponse.self
        )
    }

    public func deleteAnSso(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteSsoIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/sso/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteSsoIdResponse.self
        )
    }

    public func updateAnSso(id: String, request: Requests.PatchSsoIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchSsoIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/sso/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchSsoIdResponse.self
        )
    }
}