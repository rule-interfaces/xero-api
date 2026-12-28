public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_Accounting_Types

extension XeroAccountingContracts1.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnlineInvoice: OnlineInvoice.Interface, Sendable {
        public protocol Interface {
            func get(invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.OnlineInvoices
        }
    }
}

extension XeroAccountingContracts1.Invoices.OnlineInvoice: HTTP.Interface {}

extension XeroAccountingContracts1.Invoices.OnlineInvoice.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Invoices"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "OnlineInvoice"
    }
}
