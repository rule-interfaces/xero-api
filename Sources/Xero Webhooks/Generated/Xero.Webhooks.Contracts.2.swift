public import Xero_Webhooks_Types

extension Xero.Webhooks {
    public struct Path: Sendable {
        package let contract: XeroWebhooksContracts.API

        public init(_ api: XeroWebhooksContracts.API) { contract = api }
    }
}
