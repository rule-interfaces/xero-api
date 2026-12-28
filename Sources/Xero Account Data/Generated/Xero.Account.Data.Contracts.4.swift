public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroAccountDataContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accountBalances: XeroAccountDataContracts.API.AccountBalances { get }
            var accountMovements: XeroAccountDataContracts.API.AccountMovements { get }
            var accountTransactions: XeroAccountDataContracts.API.AccountTransactions { get }
        }
    }
}

extension XeroAccountDataContracts.API: HTTP.Interface {}
