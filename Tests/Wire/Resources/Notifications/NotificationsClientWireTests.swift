import Foundation
import Testing
import Forum

@Suite("NotificationsClient Wire Tests") struct NotificationsClientWireTests {
    @Test func listAllNotifications1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "id": "id",
                      "userId": "userId",
                      "notifierId": "notifierId",
                      "type": "type",
                      "description": "description",
                      "status": "status",
                      "threadId": "threadId",
                      "postId": "postId",
                      "privateMessageId": "privateMessageId",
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
        let expectedResponse = GetNotificationsResponse(
            data: [
                GetNotificationsResponseDataItem(
                    id: "id",
                    userId: "userId",
                    notifierId: "notifierId",
                    type: Nullable<String>.value("type"),
                    description: Nullable<String>.value("description"),
                    status: Nullable<String>.value("status"),
                    threadId: Nullable<String>.value("threadId"),
                    postId: Nullable<String>.value("postId"),
                    privateMessageId: Nullable<String>.value("privateMessageId"),
                    extendedData: Nullable<[String: JSONValue]>.value([
                        "key": JSONValue.string("value")
                    ]),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetNotificationsResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.notifications.listAllNotifications(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createANotification1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "userId": "userId",
                    "notifierId": "notifierId",
                    "type": "type",
                    "description": "description",
                    "status": "status",
                    "threadId": "threadId",
                    "postId": "postId",
                    "privateMessageId": "privateMessageId",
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
        let expectedResponse = PostNotificationsResponse(
            data: Optional(PostNotificationsResponseData(
                id: "id",
                userId: "userId",
                notifierId: "notifierId",
                type: Nullable<String>.value("type"),
                description: Nullable<String>.value("description"),
                status: Nullable<String>.value("status"),
                threadId: Nullable<String>.value("threadId"),
                postId: Nullable<String>.value("postId"),
                privateMessageId: Nullable<String>.value("privateMessageId"),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.notifications.createANotification(
            request: .init(
                userId: "userId",
                type: "type"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getANotification1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "userId": "userId",
                    "notifierId": "notifierId",
                    "type": "type",
                    "description": "description",
                    "status": "status",
                    "threadId": "threadId",
                    "postId": "postId",
                    "privateMessageId": "privateMessageId",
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
        let expectedResponse = GetNotificationsIdResponse(
            data: Optional(GetNotificationsIdResponseData(
                id: "id",
                userId: "userId",
                notifierId: "notifierId",
                type: Nullable<String>.value("type"),
                description: Nullable<String>.value("description"),
                status: Nullable<String>.value("status"),
                threadId: Nullable<String>.value("threadId"),
                postId: Nullable<String>.value("postId"),
                privateMessageId: Nullable<String>.value("privateMessageId"),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.notifications.getANotification(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteANotification1() async throws -> Void {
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
        let expectedResponse = DeleteNotificationsIdResponse(
            success: true
        )
        let response = try await client.notifications.deleteANotification(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateANotification1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "userId": "userId",
                    "notifierId": "notifierId",
                    "type": "type",
                    "description": "description",
                    "status": "status",
                    "threadId": "threadId",
                    "postId": "postId",
                    "privateMessageId": "privateMessageId",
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
        let expectedResponse = PatchNotificationsIdResponse(
            data: Optional(PatchNotificationsIdResponseData(
                id: "id",
                userId: "userId",
                notifierId: "notifierId",
                type: Nullable<String>.value("type"),
                description: Nullable<String>.value("description"),
                status: Nullable<String>.value("status"),
                threadId: Nullable<String>.value("threadId"),
                postId: Nullable<String>.value("postId"),
                privateMessageId: Nullable<String>.value("privateMessageId"),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.notifications.updateANotification(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}