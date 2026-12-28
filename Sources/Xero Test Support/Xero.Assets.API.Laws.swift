public import HTTP
public import HTTP_Router
public import Xero_Assets

extension Xero.Assets.API {
    public enum Laws {}
}

extension Xero.Assets.API.Laws {
    public static func reads(_ call: Xero.Assets.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Assets.API.router)
    }
}
