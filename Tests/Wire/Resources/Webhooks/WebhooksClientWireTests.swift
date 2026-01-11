import Foundation
import Testing
import Forum

@Suite("WebhooksClient Wire Tests") struct WebhooksClientWireTests {
    @Test func listAllWebhooks1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "id": "id",
                      "name": "name",
                      "url": "url",
                      "events": [
                        "events"
                      ],
                      "active": true,
                      "lastTriggered": "lastTriggered",
                      "failureCount": 1,
                      "createdAt": "createdAt",
                      "updatedAt": "updatedAt"
                    }
                  ],
                  "meta": {
                    "total": 1,
                    "page": 1,
                    "limit": 1
                  }
                }
                """.utf8
            )
        )
        let client = ForumClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetWebhooksResponse(
            data: [
                GetWebhooksResponseDataItem(
                    id: "id",
                    name: "name",
                    url: "url",
                    events: [
                        "events"
                    ],
                    active: true,
                    lastTriggered: Nullable<String>.value("lastTriggered"),
                    failureCount: 1,
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetWebhooksResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.webhooks.listAllWebhooks(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createAWebhook1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "name": "name",
                    "url": "url",
                    "events": [
                      "events"
                    ],
                    "active": true,
                    "lastTriggered": "lastTriggered",
                    "failureCount": 1,
                    "createdAt": "createdAt",
                    "updatedAt": "updatedAt"
                  }
                }
                """.utf8
            )
        )
        let client = ForumClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PostWebhooksResponse(
            data: Optional(PostWebhooksResponseData(
                id: "id",
                name: "name",
                url: "url",
                events: [
                    "events"
                ],
                active: true,
                lastTriggered: Nullable<String>.value("lastTriggered"),
                failureCount: 1,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.webhooks.createAWebhook(
            request: .init(
                name: "name",
                url: "url",
                events: [
                    "events"
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAWebhook1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "name": "name",
                    "url": "url",
                    "events": [
                      "events"
                    ],
                    "active": true,
                    "lastTriggered": "lastTriggered",
                    "failureCount": 1,
                    "createdAt": "createdAt",
                    "updatedAt": "updatedAt"
                  }
                }
                """.utf8
            )
        )
        let client = ForumClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetWebhooksIdResponse(
            data: Optional(GetWebhooksIdResponseData(
                id: "id",
                name: "name",
                url: "url",
                events: [
                    "events"
                ],
                active: true,
                lastTriggered: Nullable<String>.value("lastTriggered"),
                failureCount: 1,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.webhooks.getAWebhook(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAWebhook1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "success": true
                }
                """.utf8
            )
        )
        let client = ForumClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteWebhooksIdResponse(
            success: true
        )
        let response = try await client.webhooks.deleteAWebhook(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listWebhookDeliveries1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "items": [
                      {}
                    ],
                    "nextCursor": "nextCursor",
                    "count": 1
                  }
                }
                """.utf8
            )
        )
        let client = ForumClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetWebhooksIdDeliveriesResponse(
            data: GetWebhooksIdDeliveriesResponseData(
                items: [
                    GetWebhooksIdDeliveriesResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.webhooks.listWebhookDeliveries(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getADeliveryFromWebhook1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {}
                }
                """.utf8
            )
        )
        let client = ForumClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetWebhooksIdDeliveriesSubIdResponse(
            data: GetWebhooksIdDeliveriesSubIdResponseData(

            )
        )
        let response = try await client.webhooks.getADeliveryFromWebhook(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteADeliveryFromWebhook1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "success": true
                }
                """.utf8
            )
        )
        let client = ForumClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteWebhooksIdDeliveriesSubIdResponse(
            success: true
        )
        let response = try await client.webhooks.deleteADeliveryFromWebhook(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}