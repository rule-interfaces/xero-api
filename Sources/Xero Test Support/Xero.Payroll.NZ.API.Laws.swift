public import HTTP
public import HTTP_Router
public import Xero_Payroll_NZ

extension Xero.Payroll.NZ.API {
    public enum Laws {}
}

extension Xero.Payroll.NZ.API.Laws {
    public static func reads(_ call: Xero.Payroll.NZ.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Payroll.NZ.API.router)
    }
}
