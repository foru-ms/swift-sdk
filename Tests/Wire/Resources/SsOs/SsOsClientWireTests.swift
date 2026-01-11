import Foundation
import Testing
import Forum

@Suite("SsOsClient Wire Tests") struct SsOsClientWireTests {
    @Test func listAllSsOs1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "id": "id",
                      "provider": "OKTA",
                      "domain": "domain",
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
        let expectedResponse = GetSsoResponse(
            data: [
                GetSsoResponseDataItem(
                    id: "id",
                    provider: .okta,
                    domain: "domain",
                    active: true,
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetSsoResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.ssOs.listAllSsOs(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createAnSso1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "provider": "OKTA",
                    "domain": "domain",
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
        let expectedResponse = PostSsoResponse(
            data: Optional(PostSsoResponseData(
                id: "id",
                provider: .okta,
                domain: "domain",
                active: true,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.ssOs.createAnSso(
            request: .init(
                name: "name",
                clientId: "clientId",
                clientSecret: "clientSecret",
                issuer: "issuer",
                authorizationEndpoint: "authorizationEndpoint",
                tokenEndpoint: "tokenEndpoint",
                userInfoEndpoint: "userInfoEndpoint"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAnSso1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "provider": "OKTA",
                    "domain": "domain",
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
        let expectedResponse = GetSsoIdResponse(
            data: Optional(GetSsoIdResponseData(
                id: "id",
                provider: .okta,
                domain: "domain",
                active: true,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.ssOs.getAnSso(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAnSso1() async throws -> Void {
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
        let expectedResponse = DeleteSsoIdResponse(
            success: true
        )
        let response = try await client.ssOs.deleteAnSso(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateAnSso1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "provider": "OKTA",
                    "domain": "domain",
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
        let expectedResponse = PatchSsoIdResponse(
            data: Optional(PatchSsoIdResponseData(
                id: "id",
                provider: .okta,
                domain: "domain",
                active: true,
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.ssOs.updateAnSso(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}