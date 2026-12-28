public import HTTP
public import HTTP_Router
public import Xero_Files

extension Xero.Files.API {
    public enum Laws {}
}

extension Xero.Files.API.Laws {
    public static func reads(_ call: Xero.Files.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Files.API.router)
    }
}
