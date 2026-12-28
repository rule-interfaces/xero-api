public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var trackingCategories: XeroPayrollUKContracts.API.Settings.TrackingCategories { get }
            func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Settings
        }
    }
}

extension XeroPayrollUKContracts.API.Settings: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Settings"
    }
}
