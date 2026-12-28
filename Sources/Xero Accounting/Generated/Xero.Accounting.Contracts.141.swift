public import Coder
public import IETF_RFC_9562
import Xero_Accounting_Contracts_2
public import Xero_Accounting_Types

extension Xero.Accounting.Path {
    public struct User: Sendable {
        package let contract: XeroAccountingContracts.API
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Accounting.Path {
    public func user(_ userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Accounting.Path.User { .init(contract: contract, userId: userId) }
}

extension Xero.Accounting.Path.User {
    public func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Users { try await self.contract.users.get(userId: self.userId) }
}
