import Foundation
import Testing
import Forum

@Suite("TagsClient Wire Tests") struct TagsClientWireTests {
    @Test func listAllTags1() async throws -> Void {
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
        let expectedResponse = GetTagsResponse(
            data: [
                GetTagsResponseDataItem(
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
            meta: GetTagsResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.tags.listAllTags(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createATag1() async throws -> Void {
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
        let expectedResponse = PostTagsResponse(
            data: Optional(PostTagsResponseData(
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
        let response = try await client.tags.createATag(
            request: .init(name: "name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getATag1() async throws -> Void {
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
        let expectedResponse = GetTagsIdResponse(
            data: Optional(GetTagsIdResponseData(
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
        let response = try await client.tags.getATag(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteATag1() async throws -> Void {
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
        let expectedResponse = DeleteTagsIdResponse(
            success: true
        )
        let response = try await client.tags.deleteATag(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateATag1() async throws -> Void {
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
        let expectedResponse = PatchTagsIdResponse(
            data: Optional(PatchTagsIdResponseData(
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
        let response = try await client.tags.updateATag(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listTagSubscribers1() async throws -> Void {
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
        let expectedResponse = GetTagsIdSubscribersResponse(
            data: GetTagsIdSubscribersResponseData(
                items: [
                    GetTagsIdSubscribersResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.tags.listTagSubscribers(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getASubscriberFromTag1() async throws -> Void {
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
        let expectedResponse = GetTagsIdSubscribersSubIdResponse(
            data: GetTagsIdSubscribersSubIdResponseData(

            )
        )
        let response = try await client.tags.getASubscriberFromTag(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteASubscriberFromTag1() async throws -> Void {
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
        let expectedResponse = DeleteTagsIdSubscribersSubIdResponse(
            success: true
        )
        let response = try await client.tags.deleteASubscriberFromTag(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}