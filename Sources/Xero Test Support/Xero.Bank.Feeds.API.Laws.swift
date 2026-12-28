public import HTTP
public import HTTP_Router
public import Xero_Bank_Feeds

extension Xero.Bank.Feeds.API {
    public enum Laws {}
}

extension Xero.Bank.Feeds.API.Laws {
    public static func reads(_ call: Xero.Bank.Feeds.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Bank.Feeds.API.router)
    }
}
