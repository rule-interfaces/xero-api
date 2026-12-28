public import Xero_Bank_Feeds_V2_Types

extension Xero.Bank.Feeds.V2 {
    public struct Path: Sendable {
        package let contract: XeroBankFeedsV2Contracts.API

        public init(_ api: XeroBankFeedsV2Contracts.API) { contract = api }
    }
}
