public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension XeroPayrollAUContracts.API.LeaveApplications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListQuery,
                _ headers: XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListHeaders
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications
        }
    }
}

extension XeroPayrollAUContracts.API.LeaveApplications.V2: HTTP.Interface {}

extension XeroPayrollAUContracts.API.LeaveApplications.V2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/LeaveApplications/v2"
        HTTP.Query.form(XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListQuery.self)
        HTTP.Header.record(XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListHeaders.self)
    }
}

extension XeroPayrollAUContracts.API.LeaveApplications.V2 {
    public enum Request {}
}

extension XeroPayrollAUContracts.API.LeaveApplications.V2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        public var page: Int64?

        public init(where: String? = nil, order: String? = nil, page: Int64? = nil) {
            self.`where` = `where`
            self.order = order
            self.page = page
        }
    }
}

extension XeroPayrollAUContracts.API.LeaveApplications.V2.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}
