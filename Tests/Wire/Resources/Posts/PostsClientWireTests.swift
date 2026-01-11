import Foundation
import Testing
import Forum

@Suite("PostsClient Wire Tests") struct PostsClientWireTests {
    @Test func listAllPosts1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "threadId": "threadId",
                      "body": "body",
                      "userId": "userId",
                      "parentId": "parentId",
                      "extendedData": {
                        "key": "value"
                      },
                      "id": "id",
                      "depth": 1,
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
        let expectedResponse = GetPostsResponse(
            data: [
                GetPostsResponseDataItem(
                    threadId: "threadId",
                    body: "body",
                    userId: Optional("userId"),
                    parentId: Optional("parentId"),
                    extendedData: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    id: "id",
                    depth: Nullable<Int>.value(1),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetPostsResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.posts.listAllPosts(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createAPost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "threadId": "threadId",
                    "body": "body",
                    "userId": "userId",
                    "parentId": "parentId",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
                    "depth": 1,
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
        let expectedResponse = PostPostsResponse(
            data: Optional(PostPostsResponseData(
                threadId: "threadId",
                body: "body",
                userId: Optional("userId"),
                parentId: Optional("parentId"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                depth: Nullable<Int>.value(1),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.posts.createAPost(
            request: .init(
                threadId: "threadId",
                body: "body"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAPost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "threadId": "threadId",
                    "body": "body",
                    "userId": "userId",
                    "parentId": "parentId",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
                    "depth": 1,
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
        let expectedResponse = GetPostsIdResponse(
            data: Optional(GetPostsIdResponseData(
                threadId: "threadId",
                body: "body",
                userId: Optional("userId"),
                parentId: Optional("parentId"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                depth: Nullable<Int>.value(1),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.posts.getAPost(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAPost1() async throws -> Void {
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
        let expectedResponse = DeletePostsIdResponse(
            success: true
        )
        let response = try await client.posts.deleteAPost(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateAPost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "threadId": "threadId",
                    "body": "body",
                    "userId": "userId",
                    "parentId": "parentId",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
                    "depth": 1,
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
        let expectedResponse = PatchPostsIdResponse(
            data: Optional(PatchPostsIdResponseData(
                threadId: "threadId",
                body: "body",
                userId: Optional("userId"),
                parentId: Optional("parentId"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                depth: Nullable<Int>.value(1),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.posts.updateAPost(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listPostReactions1() async throws -> Void {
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
        let expectedResponse = GetPostsIdReactionsResponse(
            data: GetPostsIdReactionsResponseData(
                items: [
                    GetPostsIdReactionsResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.posts.listPostReactions(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createAReactionInPost1() async throws -> Void {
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
        let expectedResponse = PostPostsIdReactionsResponse(
            data: PostPostsIdReactionsResponseData(

            )
        )
        let response = try await client.posts.createAReactionInPost(
            id: "id",
            request: .init(type: .like),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeYourReactionFromPost1() async throws -> Void {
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
        let expectedResponse = DeletePostsIdReactionsResponse(
            success: true
        )
        let response = try await client.posts.removeYourReactionFromPost(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAReactionFromPost1() async throws -> Void {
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
        let expectedResponse = GetPostsIdReactionsSubIdResponse(
            data: GetPostsIdReactionsSubIdResponseData(

            )
        )
        let response = try await client.posts.getAReactionFromPost(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAReactionFromPost1() async throws -> Void {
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
        let expectedResponse = DeletePostsIdReactionsSubIdResponse(
            success: true
        )
        let response = try await client.posts.deleteAReactionFromPost(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listPostPosts1() async throws -> Void {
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
        let expectedResponse = GetPostsIdPostsResponse(
            data: GetPostsIdPostsResponseData(
                items: [
                    GetPostsIdPostsResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.posts.listPostPosts(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAPostFromPost1() async throws -> Void {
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
        let expectedResponse = GetPostsIdPostsSubIdResponse(
            data: GetPostsIdPostsSubIdResponseData(

            )
        )
        let response = try await client.posts.getAPostFromPost(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAPostFromPost1() async throws -> Void {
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
        let expectedResponse = DeletePostsIdPostsSubIdResponse(
            success: true
        )
        let response = try await client.posts.deleteAPostFromPost(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}