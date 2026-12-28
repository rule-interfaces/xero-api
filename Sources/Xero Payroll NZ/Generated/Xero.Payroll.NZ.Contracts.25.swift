public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var trackingCategories: XeroPayrollNZContracts.API.Settings.TrackingCategories { get }
            func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Settings
        }
    }
}

extension XeroPayrollNZContracts.API.Settings: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Settings"
    }
}
