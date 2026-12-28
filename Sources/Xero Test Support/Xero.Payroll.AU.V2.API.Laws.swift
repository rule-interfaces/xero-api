public import HTTP
public import HTTP_Router
public import Xero_Payroll_AU_V2

extension Xero.Payroll.AU.V2.API {
    public enum Laws {}
}

extension Xero.Payroll.AU.V2.API.Laws {
    public static func reads(_ call: Xero.Payroll.AU.V2.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Payroll.AU.V2.API.router)
    }
}
