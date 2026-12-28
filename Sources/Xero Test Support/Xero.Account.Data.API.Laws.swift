public import HTTP
public import HTTP_Router
public import Xero_Account_Data

extension Xero.Account.Data.API {
    public enum Laws {}
}

extension Xero.Account.Data.API.Laws {
    public static func reads(_ call: Xero.Account.Data.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Account.Data.API.router)
    }
}
