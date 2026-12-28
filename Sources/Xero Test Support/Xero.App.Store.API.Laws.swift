public import HTTP
public import HTTP_Router
public import Xero_App_Store

extension Xero.App.Store.API {
    public enum Laws {}
}

extension Xero.App.Store.API.Laws {
    public static func reads(_ call: Xero.App.Store.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.App.Store.API.router)
    }
}
