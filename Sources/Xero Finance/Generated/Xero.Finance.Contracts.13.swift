public import Xero_Finance_Types

extension Xero.Finance {
    public struct Path: Sendable {
        package let contract: XeroFinanceContracts.API

        public init(_ api: XeroFinanceContracts.API) { contract = api }
    }
}
