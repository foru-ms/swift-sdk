import Foundation
import Testing
import Forum

@Suite("IntegrationsClient Wire Tests") struct IntegrationsClientWireTests {
    @Test func listAllIntegrations1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "id": "id",
                      "type": "SLACK",
                      "name": "name",
                      "active": true,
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
        let expectedResponse = GetIntegrationsResponse(
            data: [
                GetIntegrationsResponseDataItem(
                    id: "id",
                    type: .slack,
                    name: "name",
                    active: true,
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetIntegrationsResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.integrations.listAllIntegrations(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createAnIntegration1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "type": "SLACK",
                    "name": "name",
                    "active": true,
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
        let expectedResponse = PostIntegrationsResponse(
            data: Optional(PostIntegrationsResponseData(
                id: "id",
                type: .slack,
                name: "name",
                active: true,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.integrations.createAnIntegration(
            request: .init(
                type: "type",
                config: [
                    "key": .string("value")
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAnIntegration1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "type": "SLACK",
                    "name": "name",
                    "active": true,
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
        let expectedResponse = GetIntegrationsIdResponse(
            data: Optional(GetIntegrationsIdResponseData(
                id: "id",
                type: .slack,
                name: "name",
                active: true,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.integrations.getAnIntegration(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAnIntegration1() async throws -> Void {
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
        let expectedResponse = DeleteIntegrationsIdResponse(
            success: true
        )
        let response = try await client.integrations.deleteAnIntegration(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateAnIntegration1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "type": "SLACK",
                    "name": "name",
                    "active": true,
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
        let expectedResponse = PatchIntegrationsIdResponse(
            data: Optional(PatchIntegrationsIdResponseData(
                id: "id",
                type: .slack,
                name: "name",
                active: true,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.integrations.updateAnIntegration(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}