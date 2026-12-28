public import Coder
public import IETF_RFC_9562
public import Xero_Identity_Types

extension Xero.Identity.Path {
    public struct Connection: Sendable {
        package let contract: XeroIdentityContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Identity.Path {
    public func connection(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Identity.Path.Connection { .init(contract: contract, id: id) }
}

extension Xero.Identity.Path.Connection {
    public func delete() async throws(Xero.Identity.Failure) { try await self.contract.connections.delete(id: self.id) }
}
