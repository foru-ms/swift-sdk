import Foundation
import Testing
import Forum

@Suite("RolesClient Wire Tests") struct RolesClientWireTests {
    @Test func listAllRoles1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "name": "name",
                      "slug": "slug",
                      "description": "description",
                      "color": "color",
                      "extendedData": {
                        "key": "value"
                      },
                      "id": "id",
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
        let expectedResponse = GetRolesResponse(
            data: [
                GetRolesResponseDataItem(
                    name: "name",
                    slug: Optional("slug"),
                    description: Optional("description"),
                    color: Optional("color"),
                    extendedData: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    id: "id",
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetRolesResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.roles.listAllRoles(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createARole1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "name": "name",
                    "slug": "slug",
                    "description": "description",
                    "color": "color",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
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
        let expectedResponse = PostRolesResponse(
            data: Optional(PostRolesResponseData(
                name: "name",
                slug: Optional("slug"),
                description: Optional("description"),
                color: Optional("color"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.roles.createARole(
            request: .init(name: "name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getARole1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "name": "name",
                    "slug": "slug",
                    "description": "description",
                    "color": "color",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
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
        let expectedResponse = GetRolesIdResponse(
            data: Optional(GetRolesIdResponseData(
                name: "name",
                slug: Optional("slug"),
                description: Optional("description"),
                color: Optional("color"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.roles.getARole(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteARole1() async throws -> Void {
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
        let expectedResponse = DeleteRolesIdResponse(
            success: true
        )
        let response = try await client.roles.deleteARole(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateARole1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "name": "name",
                    "slug": "slug",
                    "description": "description",
                    "color": "color",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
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
        let expectedResponse = PatchRolesIdResponse(
            data: Optional(PatchRolesIdResponseData(
                name: "name",
                slug: Optional("slug"),
                description: Optional("description"),
                color: Optional("color"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.roles.updateARole(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}