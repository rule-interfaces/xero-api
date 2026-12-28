import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct Organisation: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var organisation: Xero.Accounting.Path.Organisation { .init(contract: contract) }
}

extension Xero.Accounting.Path.Organisation {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Organisations { try await self.contract.organisation.get() }
}
