import Foundation

public final class ReportsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllReports(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetReportsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/reports",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetReportsResponse.self
        )
    }

    public func createAReport(request: Requests.PostReportsRequest, requestOptions: RequestOptions? = nil) async throws -> PostReportsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/reports",
            body: request,
            requestOptions: requestOptions,
            responseType: PostReportsResponse.self
        )
    }

    public func getAReport(id: String, requestOptions: RequestOptions? = nil) async throws -> GetReportsIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/reports/\(id)",
            requestOptions: requestOptions,
            responseType: GetReportsIdResponse.self
        )
    }

    public func deleteAReport(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteReportsIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/reports/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteReportsIdResponse.self
        )
    }
}