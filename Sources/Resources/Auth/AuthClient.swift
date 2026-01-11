import Foundation

public final class AuthClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    public func register(request: Requests.PostAuthRegisterRequest, requestOptions: RequestOptions? = nil) async throws -> PostAuthRegisterResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/auth/register",
            body: request,
            requestOptions: requestOptions,
            responseType: PostAuthRegisterResponse.self
        )
    }

    public func login(request: Requests.PostAuthLoginRequest, requestOptions: RequestOptions? = nil) async throws -> PostAuthLoginResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/auth/login",
            body: request,
            requestOptions: requestOptions,
            responseType: PostAuthLoginResponse.self
        )
    }

    public func getCurrentUser(requestOptions: RequestOptions? = nil) async throws -> GetAuthMeResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/auth/me",
            requestOptions: requestOptions,
            responseType: GetAuthMeResponse.self
        )
    }

    public func requestPasswordReset(request: Requests.PostAuthForgotPasswordRequest, requestOptions: RequestOptions? = nil) async throws -> PostAuthForgotPasswordResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/auth/forgot-password",
            body: request,
            requestOptions: requestOptions,
            responseType: PostAuthForgotPasswordResponse.self
        )
    }

    public func resetPassword(request: Requests.PostAuthResetPasswordRequest, requestOptions: RequestOptions? = nil) async throws -> PostAuthResetPasswordResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/auth/reset-password",
            body: request,
            requestOptions: requestOptions,
            responseType: PostAuthResetPasswordResponse.self
        )
    }
}