public import Coder
public import IETF_RFC_9562
public import Xero_Finance_Types

extension Xero.Finance.Path.BankStatementsPlus {
    public struct Statements: Sendable {
        package let contract: XeroFinanceContracts.API
    }
}

extension Xero.Finance.Path.BankStatementsPlus {
    public var statements: Xero.Finance.Path.BankStatementsPlus.Statements { .init(contract: contract) }
}

extension Xero.Finance.Path.BankStatementsPlus.Statements {
    public func list(
        bankAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        fromDate: String,
        toDate: String,
        summaryOnly: Bool? = nil
    ) async throws(Xero.Finance.Failure) -> Xero.Finance.BankStatementAccountingResponse {
        try await self.contract.bankStatementsPlus.statements.list(
            XeroFinanceContracts.API.BankStatementsPlus.Statements.Request.ListQuery(bankAccountId: bankAccountId, fromDate: fromDate, toDate: toDate, summaryOnly: summaryOnly)
        )
    }
}
