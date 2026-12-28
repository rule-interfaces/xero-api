public import Xero_Account_Data_Types

extension Xero.Account.Data {
    public struct Path: Sendable {
        package let contract: XeroAccountDataContracts.API

        public init(_ api: XeroAccountDataContracts.API) { contract = api }
    }
}
