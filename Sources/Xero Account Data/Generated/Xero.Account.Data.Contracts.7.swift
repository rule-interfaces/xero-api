public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Account_Data_Types

extension Xero.Account.Data.Path {
    public struct AccountMovements: Sendable {
        package let contract: XeroAccountDataContracts.API
    }
}

extension Xero.Account.Data.Path {
    public var accountMovements: Xero.Account.Data.Path.AccountMovements { .init(contract: contract) }
}

extension Xero.Account.Data.Path.AccountMovements {
    public func list(
        accountingBasis: XeroAccountDataContracts.API.AccountMovements.Request.ListQuery.AccountingBasis,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        comparisonPeriodCount: Int32? = nil,
        comparisonPeriodSize: XeroAccountDataContracts.API.AccountMovements.Request.ListQuery.ComparisonPeriodSize? = nil,
        accountIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        class: [XeroAccountDataContracts.API.AccountMovements.Request.ListQuery.Class]? = nil,
        type: [String]? = nil,
        systemAccountCodes: [String]? = nil,
        trackingItemIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        unassignedToTrackingCategoryIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Xero.Account.Data.Failure) -> Xero.Account.Data.AccountMovementsResponse {
        try await self.contract.accountMovements.list(
            XeroAccountDataContracts.API.AccountMovements.Request.ListQuery(
                accountingBasis: accountingBasis,
                startDate: startDate,
                endDate: endDate,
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
