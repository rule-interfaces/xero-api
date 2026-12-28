public import Coder
public import IETF_RFC_9562
public import Xero_Finance_Types

extension Xero.Finance.Path.FinancialStatements.Contacts {
    public struct Expense: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.FinancialStatements.Contacts {
    public var expense: Xero.Finance.Path.FinancialStatements.Contacts.Expense { .init(contract: contract) }
}

extension Xero.Finance.Path.FinancialStatements.Contacts.Expense {
    public func get(
        contactIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeManualJournals: Bool? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Xero.Finance.Failure) -> Xero.Finance.IncomeByContactResponse {
        try await self.contract.financialStatements.contacts.expense.get(
            XeroFinanceContracts.API.FinancialStatements.Contacts.Expense.Request.GetQuery(contactIds: contactIds, includeManualJournals: includeManualJournals, startDate: startDate, endDate: endDate)
        )
    }
}
