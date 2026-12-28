public import HTTP
public import HTTP_Router
public import Xero_Finance

extension Xero.Finance.API {
    public enum Laws {}
}

extension Xero.Finance.API.Laws {
    public static func reads(_ call: Xero.Finance.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Finance.API.router)
    }
}
