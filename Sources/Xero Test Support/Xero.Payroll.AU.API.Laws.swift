public import HTTP
public import HTTP_Router
public import Xero_Payroll_AU

extension Xero.Payroll.AU.API {
    public enum Laws {}
}

extension Xero.Payroll.AU.API.Laws {
    public static func reads(_ call: Xero.Payroll.AU.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Payroll.AU.API.router)
    }
}
