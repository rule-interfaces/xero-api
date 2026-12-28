import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeStatutoryLeaveBalance: Hashable, Sendable, JSON.Coded {
        @Named("leaveType")
        public var leaveType: Xero.Payroll.UK.EmployeeStatutoryLeaveBalance.LeaveType?
        @Named("balanceRemaining")
        public var balanceRemaining: Double?
        public var units: String?

        public init(leaveType: Xero.Payroll.UK.EmployeeStatutoryLeaveBalance.LeaveType? = nil, balanceRemaining: Double? = nil, units: String? = nil) {
            self.leaveType = leaveType
            self.balanceRemaining = balanceRemaining
            self.units = units
        }
    }
}

extension Xero.Payroll.UK.EmployeeStatutoryLeaveBalance.LeaveType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sick": .sick
            case "Adoption": .adoption
            case "Maternity": .maternity
            case "Paternity": .paternity
            case "Sharedparental": .sharedparental
            case "Bereavement": .bereavement
            case "NeonatalCare": .neonatalCare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sick: "Sick"
        case .adoption: "Adoption"
        case .maternity: "Maternity"
        case .paternity: "Paternity"
        case .sharedparental: "Sharedparental"
        case .bereavement: "Bereavement"
        case .neonatalCare: "NeonatalCare"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.EmployeeStatutoryLeaveBalance {
    public enum LeaveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sick
        case adoption
        case maternity
        case paternity
        case sharedparental
        case bereavement
        case neonatalCare
        case other(String)
    }
}
