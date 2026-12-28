public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Account_Data_Types

extension Xero.Account.Data.Path {
    public struct AccountBalances: Sendable {
        package let contract: XeroAccountDataContracts.API
    }
}

extension Xero.Account.Data.Path {
    public var accountBalances: Xero.Account.Data.Path.AccountBalances { .init(contract: contract) }
}

extension Xero.Account.Data.Path.AccountBalances {
    public func list(
        accountingBasis: XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.AccountingBasis,
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        comparisonPeriodCount: Int32? = nil,
        comparisonPeriodSize: XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.ComparisonPeriodSize? = nil,
        accountIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        class: [XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.Class]? = nil,
        type: [String]? = nil,
        systemAccountCodes: [String]? = nil,
        trackingItemIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        unassignedToTrackingCategoryIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Xero.Account.Data.Failure) -> Xero.Account.Data.AccountBalancesResponse {
        try await self.contract.accountBalances.list(
            XeroAccountDataContracts.API.AccountBalances.Request.ListQuery(
                accountingBasis: accountingBasis,
                date: date,
                comparisonPeriodCount: comparisonPeriodCount,
                comparisonPeriodSize: comparisonPeriodSize,
                accountIds: accountIds,
                class: `class`,
                type: type,
                systemAccountCodes: systemAccountCodes,
                trackingItemIds: trackingItemIds,
                unassignedToTrackingCategoryIds: unassignedToTrackingCategoryIds
            )
        )
    }
}
