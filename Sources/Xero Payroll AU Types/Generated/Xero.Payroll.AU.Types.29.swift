import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveBalance: Hashable, Sendable, JSON.Coded {
        @Named("LeaveName")
        public var leaveName: String?
        @Named("LeaveTypeID")
        public var leaveTypeId: String?
        @Named("NumberOfUnits")
        public var numberOfUnits: Double?
        @Named("TypeOfUnits")
        public var typeOfUnits: String?

        public init(leaveName: String? = nil, leaveTypeId: String? = nil, numberOfUnits: Double? = nil, typeOfUnits: String? = nil) {
            self.leaveName = leaveName
            self.leaveTypeId = leaveTypeId
            self.numberOfUnits = numberOfUnits
            self.typeOfUnits = typeOfUnits
        }
    }
}
