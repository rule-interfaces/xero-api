public import Coder
import Coder_Macros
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
    public struct Payslips: Payslips.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.Payslips.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Payslips
            func get(payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayslipObject
        }
    }
}

extension XeroPayrollUKContracts.API.Payslips: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Payslips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Payslips"
        HTTP.Query.form(XeroPayrollUKContracts.API.Payslips.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.Payslips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Payslips"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.Payslips {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Payslips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PayRunID")
        public var payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var page: Int64?

        public init(payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, page: Int64? = nil) {
            self.payRunId = payRunId
            self.page = page
        }
    }
}
