public import Xero_Identity_Types

extension Xero.Identity {
    public struct Path: Sendable {
        package let contract: XeroIdentityContracts.API

        public init(_ api: XeroIdentityContracts.API) { contract = api }
    }
}
