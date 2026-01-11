import Foundation
import Testing
import Forum

@Suite("PrivateMessagesClient Wire Tests") struct PrivateMessagesClientWireTests {
    @Test func listAllPrivateMessages1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "recipientId": "recipientId",
                      "senderId": "senderId",
                      "title": "title",
                      "body": "body",
                      "parentId": "parentId",
                      "extendedData": {
                        "key": "value"
                      },
                      "id": "id",
                      "status": "status",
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
        let expectedResponse = GetPrivateMessagesResponse(
            data: [
                GetPrivateMessagesResponseDataItem(
                    recipientId: "recipientId",
                    senderId: Optional("senderId"),
                    title: Optional("title"),
                    body: "body",
                    parentId: Optional("parentId"),
                    extendedData: Optional([
                        "key": JSONValue.string("value")
                    ]),
                    id: "id",
                    status: Nullable<String>.value("status"),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetPrivateMessagesResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.privateMessages.listAllPrivateMessages(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createAPrivateMessage1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "recipientId": "recipientId",
                    "senderId": "senderId",
                    "title": "title",
                    "body": "body",
                    "parentId": "parentId",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
                    "status": "status",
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
        let expectedResponse = PostPrivateMessagesResponse(
            data: Optional(PostPrivateMessagesResponseData(
                recipientId: "recipientId",
                senderId: Optional("senderId"),
                title: Optional("title"),
                body: "body",
                parentId: Optional("parentId"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                status: Nullable<String>.value("status"),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.privateMessages.createAPrivateMessage(
            request: .init(
                recipientId: "recipientId",
                body: "body"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAPrivateMessage1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "recipientId": "recipientId",
                    "senderId": "senderId",
                    "title": "title",
                    "body": "body",
                    "parentId": "parentId",
                    "extendedData": {
                      "key": "value"
                    },
                    "id": "id",
                    "status": "status",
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
        let expectedResponse = GetPrivateMessagesIdResponse(
            data: Optional(GetPrivateMessagesIdResponseData(
                recipientId: "recipientId",
                senderId: Optional("senderId"),
                title: Optional("title"),
                body: "body",
                parentId: Optional("parentId"),
                extendedData: Optional([
                    "key": JSONValue.string("value")
                ]),
                id: "id",
                status: Nullable<String>.value("status"),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.privateMessages.getAPrivateMessage(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAPrivateMessage1() async throws -> Void {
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
        let expectedResponse = DeletePrivateMessagesIdResponse(
            success: true
        )
        let response = try await client.privateMessages.deleteAPrivateMessage(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listPrivateMessageReplies1() async throws -> Void {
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
        let expectedResponse = GetPrivateMessagesIdRepliesResponse(
            data: GetPrivateMessagesIdRepliesResponseData(
                items: [
                    GetPrivateMessagesIdRepliesResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.privateMessages.listPrivateMessageReplies(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createAReplyInPrivateMessage1() async throws -> Void {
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
        let expectedResponse = PostPrivateMessagesIdRepliesResponse(
            data: PostPrivateMessagesIdRepliesResponseData(

            )
        )
        let response = try await client.privateMessages.createAReplyInPrivateMessage(
            id: "id",
            request: .init(
                recipientId: "recipientId",
                body: "body"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAReplyFromPrivateMessage1() async throws -> Void {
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
        let expectedResponse = GetPrivateMessagesIdRepliesSubIdResponse(
            data: GetPrivateMessagesIdRepliesSubIdResponseData(

            )
        )
        let response = try await client.privateMessages.getAReplyFromPrivateMessage(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAReplyFromPrivateMessage1() async throws -> Void {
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
        let expectedResponse = DeletePrivateMessagesIdRepliesSubIdResponse(
            success: true
        )
        let response = try await client.privateMessages.deleteAReplyFromPrivateMessage(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}