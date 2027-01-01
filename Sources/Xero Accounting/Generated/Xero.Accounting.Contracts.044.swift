public import Coder
public import IETF_RFC_3339
import Xero_Accounting_Contracts_2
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
    public func list(where: String? = nil, order: String? = nil, ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Users {
        try await self.contract.users.list(
            XeroAccountingContracts2.Users.Request.ListQuery(where: `where`, order: order),
            XeroAccountingContracts2.Users.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }
}
