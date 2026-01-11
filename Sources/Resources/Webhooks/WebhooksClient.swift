import Foundation

public final class WebhooksClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func listAllWebhooks(page: Int? = nil, limit: Int? = nil, search: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetWebhooksResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/webhooks",
            queryParams: [
                "page": page.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "search": search.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetWebhooksResponse.self
        )
    }

    public func createAWebhook(request: Requests.PostWebhooksRequest, requestOptions: RequestOptions? = nil) async throws -> PostWebhooksResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/webhooks",
            body: request,
            requestOptions: requestOptions,
            responseType: PostWebhooksResponse.self
        )
    }

    public func getAWebhook(id: String, requestOptions: RequestOptions? = nil) async throws -> GetWebhooksIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/webhooks/\(id)",
            requestOptions: requestOptions,
            responseType: GetWebhooksIdResponse.self
        )
    }

    public func deleteAWebhook(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteWebhooksIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/webhooks/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteWebhooksIdResponse.self
        )
    }

    public func listWebhookDeliveries(id: String, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetWebhooksIdDeliveriesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/webhooks/\(id)/deliveries",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetWebhooksIdDeliveriesResponse.self
        )
    }

    public func getADeliveryFromWebhook(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> GetWebhooksIdDeliveriesSubIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/webhooks/\(id)/deliveries/\(subId)",
            requestOptions: requestOptions,
            responseType: GetWebhooksIdDeliveriesSubIdResponse.self
        )
    }

    public func deleteADeliveryFromWebhook(id: String, subId: String, requestOptions: RequestOptions? = nil) async throws -> DeleteWebhooksIdDeliveriesSubIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/webhooks/\(id)/deliveries/\(subId)",
            requestOptions: requestOptions,
            responseType: DeleteWebhooksIdDeliveriesSubIdResponse.self
        )
    }
}