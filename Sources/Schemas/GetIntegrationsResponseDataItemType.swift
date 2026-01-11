import Foundation

/// Integration type
public enum GetIntegrationsResponseDataItemType: String, Codable, Hashable, CaseIterable, Sendable {
    case slack = "SLACK"
    case discord = "DISCORD"
    case salesforce = "SALESFORCE"
    case hubspot = "HUBSPOT"
    case okta = "OKTA"
    case auth0 = "AUTH0"
}