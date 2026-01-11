import Foundation

/// SSO provider type
public enum GetSsoResponseDataItemProvider: String, Codable, Hashable, CaseIterable, Sendable {
    case okta = "OKTA"
    case auth0 = "AUTH0"
    case saml = "SAML"
}