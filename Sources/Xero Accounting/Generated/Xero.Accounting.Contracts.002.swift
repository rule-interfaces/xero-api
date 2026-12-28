public import Xero_Accounting_Types

extension Xero.Accounting {
    public struct Path: Sendable {
        package let contract: XeroAccountingContracts.API

        public init(_ api: XeroAccountingContracts.API) { contract = api }
    }
}
