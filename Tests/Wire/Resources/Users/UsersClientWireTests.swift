import Foundation
import Testing
import Forum

@Suite("UsersClient Wire Tests") struct UsersClientWireTests {
    @Test func listAllUsers1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": [
                    {
                      "id": "id",
                      "username": "username",
                      "displayName": "displayName",
                      "bio": "bio",
                      "signature": "signature",
                      "url": "url",
                      "postsCount": 1,
                      "threadsCount": 1,
                      "isOnline": true,
                      "lastSeenAt": "lastSeenAt",
                      "roles": [
                        {
                          "id": "id",
                          "name": "name",
                          "slug": null
                        }
                      ],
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
        let expectedResponse = GetUsersResponse(
            data: [
                GetUsersResponseDataItem(
                    id: "id",
                    username: "username",
                    displayName: Nullable<String>.value("displayName"),
                    bio: Nullable<String>.value("bio"),
                    signature: Nullable<String>.value("signature"),
                    url: Nullable<String>.value("url"),
                    postsCount: Optional(1),
                    threadsCount: Optional(1),
                    isOnline: Nullable<Bool>.value(true),
                    lastSeenAt: Nullable<String>.value("lastSeenAt"),
                    roles: Optional([
                        GetUsersResponseDataItemRolesItem(
                            id: "id",
                            name: "name",
                            slug: .null
                        )
                    ]),
                    extendedData: Nullable<[String: JSONValue]>.value([
                        "key": JSONValue.string("value")
                    ]),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            meta: GetUsersResponseMeta(
                total: 1,
                page: 1,
                limit: 1
            )
        )
        let response = try await client.users.listAllUsers(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getAUser1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "username": "username",
                    "displayName": "displayName",
                    "bio": "bio",
                    "signature": "signature",
                    "url": "url",
                    "postsCount": 1,
                    "threadsCount": 1,
                    "isOnline": true,
                    "lastSeenAt": "lastSeenAt",
                    "roles": [
                      {
                        "id": "id",
                        "name": "name",
                        "slug": null
                      }
                    ],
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
        let expectedResponse = GetUsersIdResponse(
            data: Optional(GetUsersIdResponseData(
                id: "id",
                username: "username",
                displayName: Nullable<String>.value("displayName"),
                bio: Nullable<String>.value("bio"),
                signature: Nullable<String>.value("signature"),
                url: Nullable<String>.value("url"),
                postsCount: Optional(1),
                threadsCount: Optional(1),
                isOnline: Nullable<Bool>.value(true),
                lastSeenAt: Nullable<String>.value("lastSeenAt"),
                roles: Optional([
                    GetUsersIdResponseDataRolesItem(
                        id: "id",
                        name: "name",
                        slug: .null
                    )
                ]),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.users.getAUser(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAUser1() async throws -> Void {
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
        let expectedResponse = DeleteUsersIdResponse(
            success: true
        )
        let response = try await client.users.deleteAUser(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateAUser1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "data": {
                    "id": "id",
                    "username": "username",
                    "displayName": "displayName",
                    "bio": "bio",
                    "signature": "signature",
                    "url": "url",
                    "postsCount": 1,
                    "threadsCount": 1,
                    "isOnline": true,
                    "lastSeenAt": "lastSeenAt",
                    "roles": [
                      {
                        "id": "id",
                        "name": "name",
                        "slug": null
                      }
                    ],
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
        let expectedResponse = PatchUsersIdResponse(
            data: Optional(PatchUsersIdResponseData(
                id: "id",
                username: "username",
                displayName: Nullable<String>.value("displayName"),
                bio: Nullable<String>.value("bio"),
                signature: Nullable<String>.value("signature"),
                url: Nullable<String>.value("url"),
                postsCount: Optional(1),
                threadsCount: Optional(1),
                isOnline: Nullable<Bool>.value(true),
                lastSeenAt: Nullable<String>.value("lastSeenAt"),
                roles: Optional([
                    PatchUsersIdResponseDataRolesItem(
                        id: "id",
                        name: "name",
                        slug: .null
                    )
                ]),
                extendedData: Nullable<[String: JSONValue]>.value([
                    "key": JSONValue.string("value")
                ]),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            ))
        )
        let response = try await client.users.updateAUser(
            id: "id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listUserFollowers1() async throws -> Void {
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
        let expectedResponse = GetUsersIdFollowersResponse(
            data: GetUsersIdFollowersResponseData(
                items: [
                    GetUsersIdFollowersResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.users.listUserFollowers(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAFollowerFromUser1() async throws -> Void {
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
        let expectedResponse = GetUsersIdFollowersSubIdResponse(
            data: GetUsersIdFollowersSubIdResponseData(

            )
        )
        let response = try await client.users.getAFollowerFromUser(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAFollowerFromUser1() async throws -> Void {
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
        let expectedResponse = DeleteUsersIdFollowersSubIdResponse(
            success: true
        )
        let response = try await client.users.deleteAFollowerFromUser(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listUserFollowing1() async throws -> Void {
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
        let expectedResponse = GetUsersIdFollowingResponse(
            data: GetUsersIdFollowingResponseData(
                items: [
                    GetUsersIdFollowingResponseDataItemsItem(

                    )
                ],
                nextCursor: Optional("nextCursor"),
                count: 1
            )
        )
        let response = try await client.users.listUserFollowing(
            id: "id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAFollowingFromUser1() async throws -> Void {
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
        let expectedResponse = GetUsersIdFollowingSubIdResponse(
            data: GetUsersIdFollowingSubIdResponseData(

            )
        )
        let response = try await client.users.getAFollowingFromUser(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteAFollowingFromUser1() async throws -> Void {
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
        let expectedResponse = DeleteUsersIdFollowingSubIdResponse(
            success: true
        )
        let response = try await client.users.deleteAFollowingFromUser(
            id: "id",
            subId: "subId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}