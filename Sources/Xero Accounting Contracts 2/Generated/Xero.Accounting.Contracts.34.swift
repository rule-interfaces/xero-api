public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Xero_Accounting_Types

extension XeroAccountingContracts2.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgedReceivablesByContact: AgedReceivablesByContact.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroAccountingContracts2.Reports.AgedReceivablesByContact.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows
        }
    }
}

extension XeroAccountingContracts2.Reports.AgedReceivablesByContact: HTTP.Interface {}

extension XeroAccountingContracts2.Reports.AgedReceivablesByContact.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Reports/AgedReceivablesByContact"
        HTTP.Query.form(XeroAccountingContracts2.Reports.AgedReceivablesByContact.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts2.Reports.AgedReceivablesByContact {
    public enum Request {}
}

extension XeroAccountingContracts2.Reports.AgedReceivablesByContact.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("fromDate")
        public var fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("toDate")
        public var toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.contactId = contactId
            self.date = date
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}
