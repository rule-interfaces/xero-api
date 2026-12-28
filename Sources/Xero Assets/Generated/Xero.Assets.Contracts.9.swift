public import Coder
public import IETF_RFC_9562
public import Xero_Assets_Types

extension Xero.Assets.Path {
    public struct Asset: Sendable {
        package let contract: XeroAssetsContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Assets.Path {
    public func asset(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Assets.Path.Asset { .init(contract: contract, id: id) }
}

extension Xero.Assets.Path.Asset {
    public func get() async throws(Xero.Assets.Failure) -> Xero.Assets.Asset { try await self.contract.assets.get(id: self.id) }
}
