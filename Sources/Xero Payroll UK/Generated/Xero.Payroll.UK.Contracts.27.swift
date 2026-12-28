public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrackingCategories: TrackingCategories.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.TrackingCategories
        }
    }
}

extension XeroPayrollUKContracts.API.Settings.TrackingCategories: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Settings.TrackingCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Settings/trackingCategories"
    }
}
