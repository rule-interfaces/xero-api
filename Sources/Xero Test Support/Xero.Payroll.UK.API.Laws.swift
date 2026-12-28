public import HTTP
public import HTTP_Router
public import Xero_Payroll_UK

extension Xero.Payroll.UK.API {
    public enum Laws {}
}

extension Xero.Payroll.UK.API.Laws {
    public static func reads(_ call: Xero.Payroll.UK.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Xero.Payroll.UK.API.router)
    }
}
