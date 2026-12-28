public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeePayTemplate: Hashable, Sendable, JSON.Coded {
        @Named("earningTemplates")
        public var earningTemplates: [Xero.Payroll.UK.EarningsTemplate]
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(earningTemplates: [Xero.Payroll.UK.EarningsTemplate], employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.earningTemplates = earningTemplates
            self.employeeId = employeeId
        }
    }
}
