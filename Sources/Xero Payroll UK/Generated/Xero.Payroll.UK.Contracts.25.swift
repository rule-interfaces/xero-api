public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayRuns: PayRuns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.PayRuns.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRuns
            func get(payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRunObject
        }
    }
}

extension XeroPayrollUKContracts.API.PayRuns: HTTP.Interface {}

extension XeroPayrollUKContracts.API.PayRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PayRuns"
        HTTP.Query.form(XeroPayrollUKContracts.API.PayRuns.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.PayRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PayRuns"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.PayRuns {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.PayRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var status: XeroPayrollUKContracts.API.PayRuns.Request.ListQuery.Status?

        public init(page: Int64? = nil, status: XeroPayrollUKContracts.API.PayRuns.Request.ListQuery.Status? = nil) {
            self.page = page
            self.status = status
        }
    }
}

extension XeroPayrollUKContracts.API.PayRuns.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension XeroPayrollUKContracts.API.PayRuns.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft = "Draft"
        case posted = "Posted"
    }
}
