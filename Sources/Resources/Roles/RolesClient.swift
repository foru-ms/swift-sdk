import Foundation

public final class RolesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllRoles(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetRolesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/roles",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetRolesResponse.self
        )
    }

    public func createARole(request: Requests.PostRolesRequest, requestOptions: RequestOptions? = nil) async throws -> PostRolesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/roles",
            body: request,
            requestOptions: requestOptions,
            responseType: PostRolesResponse.self
        )
    }

    public func getARole(id: String, requestOptions: RequestOptions? = nil) async throws -> GetRolesIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/roles/\(id)",
            requestOptions: requestOptions,
            responseType: GetRolesIdResponse.self
        )
    }

    public func deleteARole(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteRolesIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/roles/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteRolesIdResponse.self
        )
    }

    public func updateARole(id: String, request: Requests.PatchRolesIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchRolesIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/roles/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchRolesIdResponse.self
        )
    }
}