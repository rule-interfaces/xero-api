public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroAccountingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvoiceReminders: InvoiceReminders.Interface, Sendable {
        public protocol Interface {
            var settings: XeroAccountingContracts1.InvoiceReminders.Settings { get }
        }
    }
}

extension XeroAccountingContracts1.InvoiceReminders: HTTP.Interface {}
