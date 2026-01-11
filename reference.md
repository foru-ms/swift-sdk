# Reference
## Auth
<details><summary><code>client.auth.<a href="/Sources/Resources/Auth/AuthClient.swift">register</a>(request: Requests.PostAuthRegisterRequest, requestOptions: RequestOptions?) -> PostAuthRegisterResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.auth.register(request: .init(
        username: "username",
        email: "email",
        password: "password"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostAuthRegisterRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.auth.<a href="/Sources/Resources/Auth/AuthClient.swift">login</a>(request: Requests.PostAuthLoginRequest, requestOptions: RequestOptions?) -> PostAuthLoginResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.auth.login(request: .init(
        login: "login",
        password: "password"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostAuthLoginRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.auth.<a href="/Sources/Resources/Auth/AuthClient.swift">getCurrentUser</a>(requestOptions: RequestOptions?) -> GetAuthMeResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.auth.getCurrentUser()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.auth.<a href="/Sources/Resources/Auth/AuthClient.swift">requestPasswordReset</a>(request: Requests.PostAuthForgotPasswordRequest, requestOptions: RequestOptions?) -> PostAuthForgotPasswordResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.auth.requestPasswordReset(request: .init(email: "email"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostAuthForgotPasswordRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.auth.<a href="/Sources/Resources/Auth/AuthClient.swift">resetPassword</a>(request: Requests.PostAuthResetPasswordRequest, requestOptions: RequestOptions?) -> PostAuthResetPasswordResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.auth.resetPassword(request: .init(password: "password"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostAuthResetPasswordRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Tags
<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">listAllTags</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetTagsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.listAllTags()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">createATag</a>(request: Requests.PostTagsRequest, requestOptions: RequestOptions?) -> PostTagsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.createATag(request: .init(name: "name"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostTagsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">getATag</a>(id: String, requestOptions: RequestOptions?) -> GetTagsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.getATag(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">deleteATag</a>(id: String, requestOptions: RequestOptions?) -> DeleteTagsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.deleteATag(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">updateATag</a>(id: String, request: Requests.PatchTagsIdRequest, requestOptions: RequestOptions?) -> PatchTagsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.updateATag(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchTagsIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">listTagSubscribers</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetTagsIdSubscribersResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.listTagSubscribers(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Tag ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">getASubscriberFromTag</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetTagsIdSubscribersSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.getASubscriberFromTag(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Tag ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Subscriber ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tags.<a href="/Sources/Resources/Tags/TagsClient.swift">deleteASubscriberFromTag</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeleteTagsIdSubscribersSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.tags.deleteASubscriberFromTag(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Tag ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Subscriber ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Threads
<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">listAllThreads</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetThreadsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.listAllThreads()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">createAThread</a>(request: Requests.PostThreadsRequest, requestOptions: RequestOptions?) -> PostThreadsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.createAThread(request: .init(
        title: "title",
        body: "body"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostThreadsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">getAThread</a>(id: String, requestOptions: RequestOptions?) -> GetThreadsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.getAThread(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">deleteAThread</a>(id: String, requestOptions: RequestOptions?) -> DeleteThreadsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.deleteAThread(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">updateAThread</a>(id: String, request: Requests.PatchThreadsIdRequest, requestOptions: RequestOptions?) -> PatchThreadsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.updateAThread(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchThreadsIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">listThreadPosts</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetThreadsIdPostsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.listThreadPosts(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">getAPostFromThread</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetThreadsIdPostsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.getAPostFromThread(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">deleteAPostFromThread</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeleteThreadsIdPostsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.deleteAPostFromThread(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">listThreadReactions</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetThreadsIdReactionsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.listThreadReactions(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">createAReactionInThread</a>(id: String, request: Requests.PostThreadsIdReactionsRequest, requestOptions: RequestOptions?) -> PostThreadsIdReactionsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.createAReactionInThread(
        id: "id",
        request: .init(type: .like)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PostThreadsIdReactionsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">removeYourReactionFromThread</a>(id: String, requestOptions: RequestOptions?) -> DeleteThreadsIdReactionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the authenticated user's reaction. No subId needed.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.removeYourReactionFromThread(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">getAReactionFromThread</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetThreadsIdReactionsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.getAReactionFromThread(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Reaction ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">deleteAReactionFromThread</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeleteThreadsIdReactionsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.deleteAReactionFromThread(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Reaction ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">listThreadSubscribers</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetThreadsIdSubscribersResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.listThreadSubscribers(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">getASubscriberFromThread</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetThreadsIdSubscribersSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.getASubscriberFromThread(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Subscriber ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">deleteASubscriberFromThread</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeleteThreadsIdSubscribersSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.deleteASubscriberFromThread(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Subscriber ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">getThreadPoll</a>(id: String, requestOptions: RequestOptions?) -> GetThreadsIdPollResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.getThreadPoll(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">createThreadPoll</a>(id: String, request: Requests.PostThreadsIdPollRequest, requestOptions: RequestOptions?) -> PostThreadsIdPollResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.createThreadPoll(
        id: "id",
        request: .init(
            title: "title",
            options: [
                PostThreadsIdPollRequestOptionsItem(
                    title: "title"
                )
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PostThreadsIdPollRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">updateThreadPoll</a>(id: String, request: Requests.PatchThreadsIdPollRequest, requestOptions: RequestOptions?) -> PatchThreadsIdPollResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.threads.updateThreadPoll(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Thread ID
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchThreadsIdPollRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Posts
<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">listAllPosts</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetPostsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.listAllPosts()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">createAPost</a>(request: Requests.PostPostsRequest, requestOptions: RequestOptions?) -> PostPostsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.createAPost(request: .init(
        threadId: "threadId",
        body: "body"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostPostsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">getAPost</a>(id: String, requestOptions: RequestOptions?) -> GetPostsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.getAPost(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">deleteAPost</a>(id: String, requestOptions: RequestOptions?) -> DeletePostsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.deleteAPost(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">updateAPost</a>(id: String, request: Requests.PatchPostsIdRequest, requestOptions: RequestOptions?) -> PatchPostsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.updateAPost(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchPostsIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">listPostReactions</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetPostsIdReactionsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.listPostReactions(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">createAReactionInPost</a>(id: String, request: Requests.PostPostsIdReactionsRequest, requestOptions: RequestOptions?) -> PostPostsIdReactionsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.createAReactionInPost(
        id: "id",
        request: .init(type: .like)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PostPostsIdReactionsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">removeYourReactionFromPost</a>(id: String, requestOptions: RequestOptions?) -> DeletePostsIdReactionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the authenticated user's reaction. No subId needed.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.removeYourReactionFromPost(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">getAReactionFromPost</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetPostsIdReactionsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.getAReactionFromPost(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Reaction ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">deleteAReactionFromPost</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeletePostsIdReactionsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.deleteAReactionFromPost(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Reaction ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">listPostPosts</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetPostsIdPostsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.listPostPosts(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">getAPostFromPost</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetPostsIdPostsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.getAPostFromPost(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.posts.<a href="/Sources/Resources/Posts/PostsClient.swift">deleteAPostFromPost</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeletePostsIdPostsSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.posts.deleteAPostFromPost(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Post ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PrivateMessages
<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">listAllPrivateMessages</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetPrivateMessagesResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.listAllPrivateMessages()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">createAPrivateMessage</a>(request: Requests.PostPrivateMessagesRequest, requestOptions: RequestOptions?) -> PostPrivateMessagesResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.createAPrivateMessage(request: .init(
        recipientId: "recipientId",
        body: "body"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostPrivateMessagesRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">getAPrivateMessage</a>(id: String, requestOptions: RequestOptions?) -> GetPrivateMessagesIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.getAPrivateMessage(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">deleteAPrivateMessage</a>(id: String, requestOptions: RequestOptions?) -> DeletePrivateMessagesIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.deleteAPrivateMessage(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">listPrivateMessageReplies</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetPrivateMessagesIdRepliesResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.listPrivateMessageReplies(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Private Message ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">createAReplyInPrivateMessage</a>(id: String, request: Requests.PostPrivateMessagesIdRepliesRequest, requestOptions: RequestOptions?) -> PostPrivateMessagesIdRepliesResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.createAReplyInPrivateMessage(
        id: "id",
        request: .init(
            recipientId: "recipientId",
            body: "body"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Private Message ID
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PostPrivateMessagesIdRepliesRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">getAReplyFromPrivateMessage</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetPrivateMessagesIdRepliesSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.getAReplyFromPrivateMessage(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Private Message ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Reply ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.privateMessages.<a href="/Sources/Resources/PrivateMessages/PrivateMessagesClient.swift">deleteAReplyFromPrivateMessage</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeletePrivateMessagesIdRepliesSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.privateMessages.deleteAReplyFromPrivateMessage(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Private Message ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Reply ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Users
<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">listAllUsers</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetUsersResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.listAllUsers()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">getAUser</a>(id: String, requestOptions: RequestOptions?) -> GetUsersIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.getAUser(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">deleteAUser</a>(id: String, requestOptions: RequestOptions?) -> DeleteUsersIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.deleteAUser(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">updateAUser</a>(id: String, request: Requests.PatchUsersIdRequest, requestOptions: RequestOptions?) -> PatchUsersIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.updateAUser(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchUsersIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">listUserFollowers</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetUsersIdFollowersResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.listUserFollowers(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — User ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">getAFollowerFromUser</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetUsersIdFollowersSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.getAFollowerFromUser(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — User ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Follower ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">deleteAFollowerFromUser</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeleteUsersIdFollowersSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.deleteAFollowerFromUser(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — User ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Follower ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">listUserFollowing</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetUsersIdFollowingResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.listUserFollowing(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — User ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">getAFollowingFromUser</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetUsersIdFollowingSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.getAFollowingFromUser(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — User ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Following ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/Sources/Resources/Users/UsersClient.swift">deleteAFollowingFromUser</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeleteUsersIdFollowingSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.users.deleteAFollowingFromUser(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — User ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Following ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Roles
<details><summary><code>client.roles.<a href="/Sources/Resources/Roles/RolesClient.swift">listAllRoles</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetRolesResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.roles.listAllRoles()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.roles.<a href="/Sources/Resources/Roles/RolesClient.swift">createARole</a>(request: Requests.PostRolesRequest, requestOptions: RequestOptions?) -> PostRolesResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.roles.createARole(request: .init(name: "name"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostRolesRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.roles.<a href="/Sources/Resources/Roles/RolesClient.swift">getARole</a>(id: String, requestOptions: RequestOptions?) -> GetRolesIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.roles.getARole(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.roles.<a href="/Sources/Resources/Roles/RolesClient.swift">deleteARole</a>(id: String, requestOptions: RequestOptions?) -> DeleteRolesIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.roles.deleteARole(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.roles.<a href="/Sources/Resources/Roles/RolesClient.swift">updateARole</a>(id: String, request: Requests.PatchRolesIdRequest, requestOptions: RequestOptions?) -> PatchRolesIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.roles.updateARole(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchRolesIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Reports
<details><summary><code>client.reports.<a href="/Sources/Resources/Reports/ReportsClient.swift">listAllReports</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetReportsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.reports.listAllReports()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.reports.<a href="/Sources/Resources/Reports/ReportsClient.swift">createAReport</a>(request: Requests.PostReportsRequest, requestOptions: RequestOptions?) -> PostReportsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.reports.createAReport(request: .init(type: "type"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostReportsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.reports.<a href="/Sources/Resources/Reports/ReportsClient.swift">getAReport</a>(id: String, requestOptions: RequestOptions?) -> GetReportsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.reports.getAReport(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.reports.<a href="/Sources/Resources/Reports/ReportsClient.swift">deleteAReport</a>(id: String, requestOptions: RequestOptions?) -> DeleteReportsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.reports.deleteAReport(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Notifications
<details><summary><code>client.notifications.<a href="/Sources/Resources/Notifications/NotificationsClient.swift">listAllNotifications</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetNotificationsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.notifications.listAllNotifications()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.notifications.<a href="/Sources/Resources/Notifications/NotificationsClient.swift">createANotification</a>(request: Requests.PostNotificationsRequest, requestOptions: RequestOptions?) -> PostNotificationsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.notifications.createANotification(request: .init(
        userId: "userId",
        type: "type"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostNotificationsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.notifications.<a href="/Sources/Resources/Notifications/NotificationsClient.swift">getANotification</a>(id: String, requestOptions: RequestOptions?) -> GetNotificationsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.notifications.getANotification(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.notifications.<a href="/Sources/Resources/Notifications/NotificationsClient.swift">deleteANotification</a>(id: String, requestOptions: RequestOptions?) -> DeleteNotificationsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.notifications.deleteANotification(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.notifications.<a href="/Sources/Resources/Notifications/NotificationsClient.swift">updateANotification</a>(id: String, request: Requests.PatchNotificationsIdRequest, requestOptions: RequestOptions?) -> PatchNotificationsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.notifications.updateANotification(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchNotificationsIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Webhooks
<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">listAllWebhooks</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetWebhooksResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.webhooks.listAllWebhooks()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">createAWebhook</a>(request: Requests.PostWebhooksRequest, requestOptions: RequestOptions?) -> PostWebhooksResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.webhooks.createAWebhook(request: .init(
        name: "name",
        url: "url",
        events: [
            "events"
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostWebhooksRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">getAWebhook</a>(id: String, requestOptions: RequestOptions?) -> GetWebhooksIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.webhooks.getAWebhook(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">deleteAWebhook</a>(id: String, requestOptions: RequestOptions?) -> DeleteWebhooksIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.webhooks.deleteAWebhook(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">listWebhookDeliveries</a>(id: String, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> GetWebhooksIdDeliveriesResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.webhooks.listWebhookDeliveries(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Webhook ID
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Pagination cursor
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — Items per page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">getADeliveryFromWebhook</a>(id: String, subId: String, requestOptions: RequestOptions?) -> GetWebhooksIdDeliveriesSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.webhooks.getADeliveryFromWebhook(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Webhook ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Delivery ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">deleteADeliveryFromWebhook</a>(id: String, subId: String, requestOptions: RequestOptions?) -> DeleteWebhooksIdDeliveriesSubIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.webhooks.deleteADeliveryFromWebhook(
        id: "id",
        subId: "subId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — Webhook ID
    
</dd>
</dl>

<dl>
<dd>

**subId:** `String` — Delivery ID
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Integrations
<details><summary><code>client.integrations.<a href="/Sources/Resources/Integrations/IntegrationsClient.swift">listAllIntegrations</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetIntegrationsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.integrations.listAllIntegrations()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.integrations.<a href="/Sources/Resources/Integrations/IntegrationsClient.swift">createAnIntegration</a>(request: Requests.PostIntegrationsRequest, requestOptions: RequestOptions?) -> PostIntegrationsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.integrations.createAnIntegration(request: .init(
        type: "type",
        config: [
            "key": .string("value")
        ]
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostIntegrationsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.integrations.<a href="/Sources/Resources/Integrations/IntegrationsClient.swift">getAnIntegration</a>(id: String, requestOptions: RequestOptions?) -> GetIntegrationsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.integrations.getAnIntegration(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.integrations.<a href="/Sources/Resources/Integrations/IntegrationsClient.swift">deleteAnIntegration</a>(id: String, requestOptions: RequestOptions?) -> DeleteIntegrationsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.integrations.deleteAnIntegration(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.integrations.<a href="/Sources/Resources/Integrations/IntegrationsClient.swift">updateAnIntegration</a>(id: String, request: Requests.PatchIntegrationsIdRequest, requestOptions: RequestOptions?) -> PatchIntegrationsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.integrations.updateAnIntegration(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchIntegrationsIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## SsOs
<details><summary><code>client.ssOs.<a href="/Sources/Resources/SsOs/SsOsClient.swift">listAllSsOs</a>(page: Int?, limit: Int?, search: String?, requestOptions: RequestOptions?) -> GetSsoResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.ssOs.listAllSsOs()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**search:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ssOs.<a href="/Sources/Resources/SsOs/SsOsClient.swift">createAnSso</a>(request: Requests.PostSsoRequest, requestOptions: RequestOptions?) -> PostSsoResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.ssOs.createAnSso(request: .init(
        name: "name",
        clientId: "clientId",
        clientSecret: "clientSecret",
        issuer: "issuer",
        authorizationEndpoint: "authorizationEndpoint",
        tokenEndpoint: "tokenEndpoint",
        userInfoEndpoint: "userInfoEndpoint"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostSsoRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ssOs.<a href="/Sources/Resources/SsOs/SsOsClient.swift">getAnSso</a>(id: String, requestOptions: RequestOptions?) -> GetSsoIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.ssOs.getAnSso(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ssOs.<a href="/Sources/Resources/SsOs/SsOsClient.swift">deleteAnSso</a>(id: String, requestOptions: RequestOptions?) -> DeleteSsoIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.ssOs.deleteAnSso(id: "id")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ssOs.<a href="/Sources/Resources/SsOs/SsOsClient.swift">updateAnSso</a>(id: String, request: Requests.PatchSsoIdRequest, requestOptions: RequestOptions?) -> PatchSsoIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Forum

private func main() async throws {
    let client = ForumClient(apiKey: "<value>")

    _ = try await client.ssOs.updateAnSso(
        id: "id",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PatchSsoIdRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

