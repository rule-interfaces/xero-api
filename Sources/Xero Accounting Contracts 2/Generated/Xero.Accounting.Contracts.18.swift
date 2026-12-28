public import Byte
public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import Xero_Accounting_Types

extension XeroAccountingContracts2.PurchaseOrders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pdf: Pdf.Interface, Sendable {
        public protocol Interface {
            func get(purchaseOrderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> [Byte]
        }
    }
}

extension XeroAccountingContracts2.PurchaseOrders.Pdf: HTTP.Interface {}

extension XeroAccountingContracts2.PurchaseOrders.Pdf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/PurchaseOrders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "pdf"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/pdf"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Accounting.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "pdf"), or: Xero.Accounting.Failure.refusal)
    }
}
