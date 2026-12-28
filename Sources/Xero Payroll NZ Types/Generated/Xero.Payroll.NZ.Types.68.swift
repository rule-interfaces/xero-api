public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeLeaveBalance: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var balance: Double?
        @Named("typeOfUnits")
        public var typeOfUnits: String?

        public init(name: String? = nil, leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, balance: Double? = nil, typeOfUnits: String? = nil) {
            self.name = name
            self.leaveTypeId = leaveTypeId
            self.balance = balance
            self.typeOfUnits = typeOfUnits
        }
    }
}
