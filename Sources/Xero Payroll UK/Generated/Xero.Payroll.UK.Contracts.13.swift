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

extension XeroPayrollUKContracts.API.StatutoryLeaves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func list(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroPayrollUKContracts.API.StatutoryLeaves.Summary.Request.ListQuery
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutoryLeavesSummaries
        }
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Summary: HTTP.Interface {}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Summary.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/StatutoryLeaves/Summary"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroPayrollUKContracts.API.StatutoryLeaves.Summary.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Summary {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("activeOnly")
        public var activeOnly: Bool?

        public init(activeOnly: Bool? = nil) {
            self.activeOnly = activeOnly
        }
    }
}
