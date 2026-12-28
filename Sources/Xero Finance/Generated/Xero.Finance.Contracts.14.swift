public import Xero_Finance_Types

extension Xero.Finance.Path {
    public struct CashValidation: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path {
    public var cashValidation: Xero.Finance.Path.CashValidation { .init(contract: contract) }
}

extension Xero.Finance.Path.CashValidation {
    public func list(balanceDate: String? = nil, asAtSystemDate: String? = nil, beginDate: String? = nil) async throws(Xero.Finance.Failure) -> [Xero.Finance.CashValidationResponse] {
        try await self.contract.cashValidation.list(XeroFinanceContracts.API.CashValidation.Request.ListQuery(balanceDate: balanceDate, asAtSystemDate: asAtSystemDate, beginDate: beginDate))
    }
}
