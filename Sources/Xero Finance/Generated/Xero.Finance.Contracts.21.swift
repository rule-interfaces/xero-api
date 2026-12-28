public import Coder
public import IETF_RFC_9562
public import Xero_Finance_Types

extension Xero.Finance.Path.FinancialStatements.Contacts {
    public struct Revenue: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.FinancialStatements.Contacts {
    public var revenue: Xero.Finance.Path.FinancialStatements.Contacts.Revenue { .init(contract: contract) }
}

extension Xero.Finance.Path.FinancialStatements.Contacts.Revenue {
    public func get(
        contactIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeManualJournals: Bool? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Xero.Finance.Failure) -> Xero.Finance.IncomeByContactResponse {
        try await self.contract.financialStatements.contacts.revenue.get(
            XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue.Request.GetQuery(contactIds: contactIds, includeManualJournals: includeManualJournals, startDate: startDate, endDate: endDate)
        )
    }
}
