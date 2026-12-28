import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path.Organisation {
    public struct Actions: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path.Organisation {
    public var actions: Xero.Accounting.Path.Organisation.Actions { .init(contract: contract) }
}

extension Xero.Accounting.Path.Organisation.Actions {
    public func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Actions { try await self.contract.organisation.actions.list() }
}
