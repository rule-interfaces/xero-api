public import Xero_Bank_Feeds_Types

extension Xero.Bank.Feeds {
    public struct Path: Sendable {
        package let contract: XeroBankFeedsContracts.API

        public init(_ api: XeroBankFeedsContracts.API) { contract = api }
    }
}
