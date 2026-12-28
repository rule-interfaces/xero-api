public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroFinanceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BankStatementsPlus: BankStatementsPlus.Interface, Sendable {
        public protocol Interface {
            var statements: XeroFinanceContracts.API.BankStatementsPlus.Statements { get }
        }
    }
}

extension XeroFinanceContracts.API.BankStatementsPlus: HTTP.Interface {}
