import Foundation

/// Use this class to access the different functions within the SDK. You can instantiate any number of clients with different configuration that will propagate to these functions.
public final class ForumClient: Sendable {
    public let auth: AuthClient
    public let tags: TagsClient
    public let threads: ThreadsClient
    public let posts: PostsClient
    public let privateMessages: PrivateMessagesClient
    public let users: UsersClient
    public let roles: RolesClient
    public let reports: ReportsClient
    public let notifications: NotificationsClient
    public let webhooks: WebhooksClient
    public let integrations: IntegrationsClient
    public let ssOs: SsOsClient
    private let httpClient: HTTPClient

    /// Initialize the client with the specified configuration.
    ///
    /// - Parameter baseURL: The base URL to use for requests from the client. If not provided, the default base URL will be used.
    /// - Parameter apiKey: The API key to use for authentication.
    /// - Parameter headers: Additional headers to send with each request.
    /// - Parameter timeout: Request timeout in seconds. Defaults to 60 seconds. Ignored if a custom `urlSession` is provided.
    /// - Parameter maxRetries: Maximum number of retries for failed requests. Defaults to 2.
    /// - Parameter urlSession: Custom `URLSession` to use for requests. If not provided, a default session will be created with the specified timeout.
    public convenience init(
        baseURL: String = ForumEnvironment.production.rawValue,
        apiKey: String? = nil,
        headers: [String: String]? = nil,
        timeout: Int? = nil,
        maxRetries: Int? = nil,
        urlSession: Networking.URLSession? = nil
    ) {
        self.init(
            baseURL: baseURL,
            headerAuth: apiKey.map {
                .init(key: $0, header: "x-api-key")
            },
            bearerAuth: nil,
            basicAuth: nil,
            headers: headers,
            timeout: timeout,
            maxRetries: maxRetries,
            urlSession: urlSession
        )
    }

    init(
        baseURL: String,
        headerAuth: ClientConfig.HeaderAuth? = nil,
        bearerAuth: ClientConfig.BearerAuth? = nil,
        basicAuth: ClientConfig.BasicAuth? = nil,
        headers: [String: String]? = nil,
        timeout: Int? = nil,
        maxRetries: Int? = nil,
        urlSession: Networking.URLSession? = nil
    ) {
        let config = ClientConfig(
            baseURL: baseURL,
            headerAuth: headerAuth,
            bearerAuth: bearerAuth,
            basicAuth: basicAuth,
            headers: headers,
            timeout: timeout,
            maxRetries: maxRetries,
            urlSession: urlSession
        )
        self.auth = AuthClient(config: config)
        self.tags = TagsClient(config: config)
        self.threads = ThreadsClient(config: config)
        self.posts = PostsClient(config: config)
        self.privateMessages = PrivateMessagesClient(config: config)
        self.users = UsersClient(config: config)
        self.roles = RolesClient(config: config)
        self.reports = ReportsClient(config: config)
        self.notifications = NotificationsClient(config: config)
        self.webhooks = WebhooksClient(config: config)
        self.integrations = IntegrationsClient(config: config)
        self.ssOs = SsOsClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }
}