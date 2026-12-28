public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Accounting_Types

extension XeroAccountingContracts1.InvoiceReminders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.InvoiceReminders
        }
    }
}

extension XeroAccountingContracts1.InvoiceReminders.Settings: HTTP.Interface {}

extension XeroAccountingContracts1.InvoiceReminders.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/InvoiceReminders/Settings"
    }
}
