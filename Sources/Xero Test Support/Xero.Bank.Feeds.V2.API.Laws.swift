public import HTTP
public import HTTP_Router
public import Xero_Bank_Feeds_V2

extension Xero.Bank.Feeds.V2.API {
    public enum Laws {}
}

extension Xero.Bank.Feeds.V2.API.Laws {
    public static func reads(_ call: Xero.Bank.Feeds.V2.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Bank.Feeds.V2.API.router)
    }
}
