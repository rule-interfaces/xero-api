public import Xero_Accounting_Contracts_1
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct ContactGroups: Sendable {
        package let contract: XeroAccountingContracts.API
    }
}

extension Xero.Accounting.Path {
    public var contactGroups: Xero.Accounting.Path.ContactGroups { .init(contract: contract) }
}

extension Xero.Accounting.Path.ContactGroups {
    public func list(where: String? = nil, order: String? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups {
        try await self.contract.contactGroups.list(XeroAccountingContracts1.ContactGroups.Request.ListQuery(where: `where`, order: order))
    }

    public func create(
        _ headers: XeroAccountingContracts1.ContactGroups.Request.CreateHeaders,
        _ request: XeroAccountingContracts1.ContactGroups.Request.Create
    ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ContactGroups {
        try await self.contract.contactGroups.create(headers, request)
    }
}
