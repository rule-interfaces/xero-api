public import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Users: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var users: Xero.Accounting.Path.Users { .init(contract: contract) }
}

extension Xero.Accounting.Path.Users {
    public func list(
        _ query: XeroAccountingContracts2.Users.Request.ListQuery,
        _ headers: XeroAccountingContracts2.Users.Request.ListHeaders
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Users {
        try await self.contract.users.list(query, headers)
    }
}
