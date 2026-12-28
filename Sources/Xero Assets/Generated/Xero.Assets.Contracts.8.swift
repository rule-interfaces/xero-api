public import Xero_Assets_Types

extension Xero.Assets.Path {
    public struct Settings: Sendable {
        package let contract: XeroAssetsContracts.API
    }
}

extension Xero.Assets.Path {
    public var settings: Xero.Assets.Path.Settings { .init(contract: contract) }
}

extension Xero.Assets.Path.Settings {
    public func get() async throws(Xero.Assets.Failure) -> Xero.Assets.Setting { try await self.contract.settings.get() }
}
