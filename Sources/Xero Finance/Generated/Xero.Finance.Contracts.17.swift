public import Xero_Finance_Types

extension Xero.Finance.Path.FinancialStatements {
    public struct Cashflow: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.FinancialStatements {
    public var cashflow: Xero.Finance.Path.FinancialStatements.Cashflow { .init(contract: contract) }
}

extension Xero.Finance.Path.FinancialStatements.Cashflow {
    public func get(startDate: String? = nil, endDate: String? = nil) async throws(Xero.Finance.Failure) -> Xero.Finance.CashflowResponse {
        try await self.contract.financialStatements.cashflow.get(XeroFinanceContracts.API.FinancialStatements.Cashflow.Request.GetQuery(startDate: startDate, endDate: endDate))
    }
}
