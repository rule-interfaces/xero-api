public import HTTP
public import HTTP_Router
public import Xero_Accounting

extension Xero.Accounting.API {
    public enum Laws {}
}

extension Xero.Accounting.API.Laws {
    public static func reads(_ call: Xero.Accounting.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Accounting.API.router)
    }
}
