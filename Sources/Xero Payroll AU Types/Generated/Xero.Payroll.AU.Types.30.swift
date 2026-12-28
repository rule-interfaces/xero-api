public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperMembership: Hashable, Sendable, JSON.Coded {
        @Named("SuperFundID")
        public var superFundId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("EmployeeNumber")
        public var employeeNumber: String
        @Named("SuperMembershipID")
        public var superMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(superFundId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, employeeNumber: String, superMembershipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.superFundId = superFundId
            self.employeeNumber = employeeNumber
            self.superMembershipId = superMembershipId
        }
    }
}
