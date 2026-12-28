public import Coder
public import IETF_RFC_9562
public import Xero_Identity_Types

extension Xero.Identity.Path {
    public struct Connections: Sendable {
        package let contract: XeroIdentityContracts.API
    }
}

extension Xero.Identity.Path {
    public var connections: Xero.Identity.Path.Connections { .init(contract: contract) }
}

extension Xero.Identity.Path.Connections {
    public func list(authEventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Xero.Identity.Failure) -> [Xero.Identity.Connection] {
        try await self.contract.connections.list(XeroIdentityContracts.API.Connections.Request.ListQuery(authEventId: authEventId))
    }
}
