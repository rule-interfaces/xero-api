public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroFinanceContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var cashValidation: XeroFinanceContracts.API.CashValidation { get }
            var financialStatements: XeroFinanceContracts.API.FinancialStatements { get }
            var bankStatementsPlus: XeroFinanceContracts.API.BankStatementsPlus { get }
        }
    }
}

extension XeroFinanceContracts.API: HTTP.Interface {}
