public import HTTP
public import HTTP_Router
public import Xero_Identity

extension Xero.Identity.API {
    public enum Laws {}
}

extension Xero.Identity.API.Laws {
    public static func reads(_ call: Xero.Identity.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Identity.API.router)
    }
}
