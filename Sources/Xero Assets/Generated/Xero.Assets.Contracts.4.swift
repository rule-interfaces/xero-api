public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroAssetsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var assets: XeroAssetsContracts.API.Assets { get }
            var assetTypes: XeroAssetsContracts.API.AssetTypes { get }
            var settings: XeroAssetsContracts.API.Settings { get }
        }
    }
}

extension XeroAssetsContracts.API: HTTP.Interface {}
