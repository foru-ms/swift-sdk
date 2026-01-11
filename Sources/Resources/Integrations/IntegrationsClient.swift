import Foundation

public final class IntegrationsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllIntegrations(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetIntegrationsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/integrations",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetIntegrationsResponse.self
        )
    }

    public func createAnIntegration(request: Requests.PostIntegrationsRequest, requestOptions: RequestOptions? = nil) async throws -> PostIntegrationsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/integrations",
            body: request,
            requestOptions: requestOptions,
            responseType: PostIntegrationsResponse.self
        )
    }

    public func getAnIntegration(id: String, requestOptions: RequestOptions? = nil) async throws -> GetIntegrationsIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/integrations/\(id)",
            requestOptions: requestOptions,
            responseType: GetIntegrationsIdResponse.self
        )
    }

    public func deleteAnIntegration(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteIntegrationsIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/integrations/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteIntegrationsIdResponse.self
        )
    }

    public func updateAnIntegration(id: String, request: Requests.PatchIntegrationsIdRequest, requestOptions: RequestOptions? = nil) async throws -> PatchIntegrationsIdResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/integrations/\(id)",
            body: request,
            requestOptions: requestOptions,
            responseType: PatchIntegrationsIdResponse.self
        )
    }
}