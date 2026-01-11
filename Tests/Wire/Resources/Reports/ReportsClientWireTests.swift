import Foundation
import Testing
import Forum

@Suite("ReportsClient Wire Tests") struct ReportsClientWireTests {
    @Test func listAllReports1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "type": "type",
                      "description": "description",
                      "userId": "userId",
                      "reportedId": "reportedId",
                      "threadId": "threadId",
                      "postId": "postId",
                      "privateMessageId": "privateMessageId",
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
        let expectedResponse = GetReportsResponse(
            data: [
                GetReportsResponseDataItem(
                    type: "type",
                    description: Optional("description"),
                    userId: Optional("userId"),
                    reportedId: Optional("reportedId"),
                    threadId: Optional("threadId"),
                    postId: Optional("postId"),
                    privateMessageId: Optional("privateMessageId"),
                    id: "id",
                    status: Nullable<String>.value("status"),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetReportsResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.reports.listAllReports(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func createAReport1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "type": "type",
                    "description": "description",
                    "userId": "userId",
                    "reportedId": "reportedId",
                    "threadId": "threadId",
                    "postId": "postId",
                    "privateMessageId": "privateMessageId",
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
        let expectedResponse = PostReportsResponse(
            data: Optional(PostReportsResponseData(
                type: "type",
                description: Optional("description"),
                userId: Optional("userId"),
                reportedId: Optional("reportedId"),
                threadId: Optional("threadId"),
                postId: Optional("postId"),
                privateMessageId: Optional("privateMessageId"),
                id: "id",
                status: Nullable<String>.value("status"),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.reports.createAReport(
            request: .init(type: "type"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAReport1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "type": "type",
                    "description": "description",
                    "userId": "userId",
                    "reportedId": "reportedId",
                    "threadId": "threadId",
                    "postId": "postId",
                    "privateMessageId": "privateMessageId",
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
        let expectedResponse = GetReportsIdResponse(
            data: Optional(GetReportsIdResponseData(
                type: "type",
                description: Optional("description"),
                userId: Optional("userId"),
                reportedId: Optional("reportedId"),
                threadId: Optional("threadId"),
                postId: Optional("postId"),
                privateMessageId: Optional("privateMessageId"),
                id: "id",
                status: Nullable<String>.value("status"),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.reports.getAReport(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAReport1() async throws -> Void {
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
        let expectedResponse = DeleteReportsIdResponse(
            success: true
        )
        let response = try await client.reports.deleteAReport(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}