import Foundation
import Testing
import Forum

@Suite("ThreadsClient Wire Tests") struct ThreadsClientWireTests {
    @Test func listAllThreads1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "title": "title",
                      "body": "body",
                      "userId": "userId",
                      "tags": [
                        "tags"
                      ],
                      "poll": {
                        "title": "title",
                        "options": [
                          {
                            "title": "title"
                          }
                        ]
                      },
                      "id": "id",
                      "slug": "slug",
                      "locked": true,
                      "pinned": true,
                      "views": 1,
                      "postsCount": 1,
                      "lastPostAt": "lastPostAt",
                      "extendedData": {
                        "key": "value"
                      },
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
        let expectedResponse = GetThreadsResponse(
            data: [
                GetThreadsResponseDataItem(
                    title: "title",
                    body: "body",
                    userId: Optional("userId"),
                    tags: Optional([
                        "tags"
                    ]),
                    poll: Optional(GetThreadsResponseDataItemPoll(
                        title: "title",
                        options: [
                            GetThreadsResponseDataItemPollOptionsItem(
                                title: "title"
                            )
                        ]
                    )),
                    id: "id",
                    slug: Nullable<String>.value("slug"),
                    locked: Nullable<Bool>.value(true),
                    pinned: Nullable<Bool>.value(true),
                    views: 1,
                    postsCount: 1,
                    lastPostAt: Nullable<String>.value("lastPostAt"),
                    extendedData: Nullable<[String: JSONValue]>.value([
                        "key": JSONValue.string("value")
                    ]),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetThreadsResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.threads.listAllThreads(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createAThread1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "title": "title",
                    "body": "body",
                    "userId": "userId",
                    "tags": [
                      "tags"
                    ],
                    "poll": {
                      "title": "title",
                      "options": [
                        {
                          "title": "title"
                        }
                      ]
                    },
                    "id": "id",
                    "slug": "slug",
                    "locked": true,
                    "pinned": true,
                    "views": 1,
                    "postsCount": 1,
                    "lastPostAt": "lastPostAt",
                    "extendedData": {
                      "key": "value"
                    },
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
        let expectedResponse = PostThreadsResponse(
            data: Optional(PostThreadsResponseData(
                title: "title",
                body: "body",
                userId: Optional("userId"),
                tags: Optional([
                    "tags"
                ]),
                poll: Optional(PostThreadsResponseDataPoll(
                    title: "title",
                    options: [
                        PostThreadsResponseDataPollOptionsItem(
                            title: "title"
                        )
                    ]
                )),
                id: "id",
                slug: Nullable<String>.value("slug"),
                locked: Nullable<Bool>.value(true),
                pinned: Nullable<Bool>.value(true),
                views: 1,
                postsCount: 1,
                lastPostAt: Nullable<String>.value("lastPostAt"),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.threads.createAThread(
            request: .init(
                title: "title",
                body: "body"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAThread1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "title": "title",
                    "body": "body",
                    "userId": "userId",
                    "tags": [
                      "tags"
                    ],
                    "poll": {
                      "title": "title",
                      "options": [
                        {
                          "title": "title"
                        }
                      ]
                    },
                    "id": "id",
                    "slug": "slug",
                    "locked": true,
                    "pinned": true,
                    "views": 1,
                    "postsCount": 1,
                    "lastPostAt": "lastPostAt",
                    "extendedData": {
                      "key": "value"
                    },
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
        let expectedResponse = GetThreadsIdResponse(
            data: Optional(GetThreadsIdResponseData(
                title: "title",
                body: "body",
                userId: Optional("userId"),
                tags: Optional([
                    "tags"
                ]),
                poll: Optional(GetThreadsIdResponseDataPoll(
                    title: "title",
                    options: [
                        GetThreadsIdResponseDataPollOptionsItem(
                            title: "title"
                        )
                    ]
                )),
                id: "id",
                slug: Nullable<String>.value("slug"),
                locked: Nullable<Bool>.value(true),
                pinned: Nullable<Bool>.value(true),
                views: 1,
                postsCount: 1,
                lastPostAt: Nullable<String>.value("lastPostAt"),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.threads.getAThread(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAThread1() async throws -> Void {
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
        let expectedResponse = DeleteThreadsIdResponse(
            success: true
        )
        let response = try await client.threads.deleteAThread(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateAThread1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "title": "title",
                    "body": "body",
                    "userId": "userId",
                    "tags": [
                      "tags"
                    ],
                    "poll": {
                      "title": "title",
                      "options": [
                        {
                          "title": "title"
                        }
                      ]
                    },
                    "id": "id",
                    "slug": "slug",
                    "locked": true,
                    "pinned": true,
                    "views": 1,
                    "postsCount": 1,
                    "lastPostAt": "lastPostAt",
                    "extendedData": {
                      "key": "value"
                    },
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
        let expectedResponse = PatchThreadsIdResponse(
            data: Optional(PatchThreadsIdResponseData(
                title: "title",
                body: "body",
                userId: Optional("userId"),
                tags: Optional([
                    "tags"
                ]),
                poll: Optional(PatchThreadsIdResponseDataPoll(
                    title: "title",
                    options: [
                        PatchThreadsIdResponseDataPollOptionsItem(
                            title: "title"
                        )
                    ]
                )),
                id: "id",
                slug: Nullable<String>.value("slug"),
                locked: Nullable<Bool>.value(true),
                pinned: Nullable<Bool>.value(true),
                views: 1,
                postsCount: 1,
                lastPostAt: Nullable<String>.value("lastPostAt"),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.threads.updateAThread(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listThreadPosts1() async throws -> Void {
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
        let expectedResponse = GetThreadsIdPostsResponse(
            data: GetThreadsIdPostsResponseData(
                items: [
                    GetThreadsIdPostsResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.threads.listThreadPosts(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAPostFromThread1() async throws -> Void {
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
        let expectedResponse = GetThreadsIdPostsSubIdResponse(
            data: GetThreadsIdPostsSubIdResponseData(

            )
        )
        let response = try await client.threads.getAPostFromThread(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAPostFromThread1() async throws -> Void {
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
        let expectedResponse = DeleteThreadsIdPostsSubIdResponse(
            success: true
        )
        let response = try await client.threads.deleteAPostFromThread(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listThreadReactions1() async throws -> Void {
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
        let expectedResponse = GetThreadsIdReactionsResponse(
            data: GetThreadsIdReactionsResponseData(
                items: [
                    GetThreadsIdReactionsResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.threads.listThreadReactions(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createAReactionInThread1() async throws -> Void {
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
        let expectedResponse = PostThreadsIdReactionsResponse(
            data: PostThreadsIdReactionsResponseData(

            )
        )
        let response = try await client.threads.createAReactionInThread(
            id: "id",
            request: .init(type: .like),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func removeYourReactionFromThread1() async throws -> Void {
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
        let expectedResponse = DeleteThreadsIdReactionsResponse(
            success: true
        )
        let response = try await client.threads.removeYourReactionFromThread(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAReactionFromThread1() async throws -> Void {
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
        let expectedResponse = GetThreadsIdReactionsSubIdResponse(
            data: GetThreadsIdReactionsSubIdResponseData(

            )
        )
        let response = try await client.threads.getAReactionFromThread(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAReactionFromThread1() async throws -> Void {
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
        let expectedResponse = DeleteThreadsIdReactionsSubIdResponse(
            success: true
        )
        let response = try await client.threads.deleteAReactionFromThread(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listThreadSubscribers1() async throws -> Void {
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
        let expectedResponse = GetThreadsIdSubscribersResponse(
            data: GetThreadsIdSubscribersResponseData(
                items: [
                    GetThreadsIdSubscribersResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.threads.listThreadSubscribers(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getASubscriberFromThread1() async throws -> Void {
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
        let expectedResponse = GetThreadsIdSubscribersSubIdResponse(
            data: GetThreadsIdSubscribersSubIdResponseData(

            )
        )
        let response = try await client.threads.getASubscriberFromThread(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteASubscriberFromThread1() async throws -> Void {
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
        let expectedResponse = DeleteThreadsIdSubscribersSubIdResponse(
            success: true
        )
        let response = try await client.threads.deleteASubscriberFromThread(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getThreadPoll1() async throws -> Void {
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
        let expectedResponse = GetThreadsIdPollResponse(
            data: GetThreadsIdPollResponseData(

            )
        )
        let response = try await client.threads.getThreadPoll(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createThreadPoll1() async throws -> Void {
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
        let expectedResponse = PostThreadsIdPollResponse(
            data: PostThreadsIdPollResponseData(

            )
        )
        let response = try await client.threads.createThreadPoll(
            id: "id",
            request: .init(
                title: "title",
                options: [
                    PostThreadsIdPollRequestOptionsItem(
                        title: "title"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateThreadPoll1() async throws -> Void {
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
        let expectedResponse = PatchThreadsIdPollResponse(
            data: PatchThreadsIdPollResponseData(

            )
        )
        let response = try await client.threads.updateThreadPoll(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}