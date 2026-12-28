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
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StatutoryDeductions: StatutoryDeductions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.StatutoryDeductions.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.StatutoryDeductions
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.StatutoryDeductionObject
        }
    }
}

extension XeroPayrollNZContracts.API.StatutoryDeductions: HTTP.Interface {}

extension XeroPayrollNZContracts.API.StatutoryDeductions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/StatutoryDeductions"
        HTTP.Query.form(XeroPayrollNZContracts.API.StatutoryDeductions.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.StatutoryDeductions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/StatutoryDeductions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.StatutoryDeductions {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.StatutoryDeductions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}
