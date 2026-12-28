public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Assets_Types

extension XeroAssetsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Xero.Assets.Failure) -> Xero.Assets.Setting
        }
    }
}

extension XeroAssetsContracts.API.Settings: HTTP.Interface {}

extension XeroAssetsContracts.API.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "assets.xro/1.0/Settings"
    }
}
