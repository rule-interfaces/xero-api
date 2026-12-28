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
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StatutoryLeaveBalance: StatutoryLeaveBalance.Interface, Sendable {
        public protocol Interface {
            func get(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance.Request.GetQuery
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutoryLeaveBalanceObject
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "StatutoryLeaveBalance"
        HTTP.Query.form(XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance.Request.GetQuery.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("LeaveType")
        public var leaveType: String?
        @Named("AsOfDate")
        public var asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(leaveType: String? = nil, asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.leaveType = leaveType
            self.asOfDate = asOfDate
        }
    }
}
