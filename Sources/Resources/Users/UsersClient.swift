import Foundation

public final class UsersClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllUsers(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetUsersResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetUsersResponse.self
        )
    }

    public func getAUser(id: String, requestOptions: RequestOptions? = nil) async throws -> GetUsersIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/\(id)",
            requestOptions: requestOptions,
            responseType: GetUsersIdResponse.self
        )
    }

    public func deleteAUser(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteUsersIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/users/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteUsersIdResponse.self
        )
    }

    public func updateAUser(id: String, request: Requests.PatchUsersIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchUsersIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/users/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchUsersIdResponse.self
        )
    }

    public func listUserFollowers(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetUsersIdFollowersResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/\(id)/followers",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetUsersIdFollowersResponse.self
        )
    }

    public func getAFollowerFromUser(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetUsersIdFollowersSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/\(id)/followers/\(subId)",
            requestOptions: requestOptions,
            responseType: GetUsersIdFollowersSubIdResponse.self
        )
    }

    public func deleteAFollowerFromUser(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteUsersIdFollowersSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/users/\(id)/followers/\(subId)",
            requestOptions: requestOptions,
            responseType: DeleteUsersIdFollowersSubIdResponse.self
        )
    }

    public func listUserFollowing(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetUsersIdFollowingResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/\(id)/following",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetUsersIdFollowingResponse.self
        )
    }

    public func getAFollowingFromUser(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetUsersIdFollowingSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/\(id)/following/\(subId)",
            requestOptions: requestOptions,
            responseType: GetUsersIdFollowingSubIdResponse.self
        )
    }

    public func deleteAFollowingFromUser(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteUsersIdFollowingSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/users/\(id)/following/\(subId)",
            requestOptions: requestOptions,
            responseType: DeleteUsersIdFollowingSubIdResponse.self
        )
    }
}