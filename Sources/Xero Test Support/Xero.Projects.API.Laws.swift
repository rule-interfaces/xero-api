public import HTTP
public import HTTP_Router
public import Xero_Projects

extension Xero.Projects.API {
    public enum Laws {}
}

extension Xero.Projects.API.Laws {
    public static func reads(_ call: Xero.Projects.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Projects.API.router)
    }
}
