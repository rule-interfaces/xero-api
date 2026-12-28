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
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LeavePeriods: LeavePeriods.Interface, Sendable {
        public protocol Interface {
            func list(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroPayrollNZContracts.API.Employees.LeavePeriods.Request.ListQuery
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeavePeriods
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.LeavePeriods: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.LeavePeriods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "LeavePeriods"
        HTTP.Query.form(XeroPayrollNZContracts.API.Employees.LeavePeriods.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.LeavePeriods {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.LeavePeriods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
