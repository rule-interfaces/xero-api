public import Xero_Finance_Types

extension Xero.Finance.Path.FinancialStatements {
    public struct TrialBalance: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.FinancialStatements {
    public var trialBalance: Xero.Finance.Path.FinancialStatements.TrialBalance { .init(contract: contract) }
}

extension Xero.Finance.Path.FinancialStatements.TrialBalance {
    public func get(endDate: String? = nil) async throws(Xero.Finance.Failure) -> Xero.Finance.TrialBalanceResponse {
        try await self.contract.financialStatements.trialBalance.get(XeroFinanceContracts.API.FinancialStatements.TrialBalance.Request.GetQuery(endDate: endDate))
    }
}
