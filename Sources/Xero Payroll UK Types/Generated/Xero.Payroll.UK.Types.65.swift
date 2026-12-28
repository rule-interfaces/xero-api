public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeStatutoryLeaveSummary: Hashable, Sendable, JSON.Coded {
        @Named("statutoryLeaveID")
        public var statutoryLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: Xero.Payroll.UK.EmployeeStatutoryLeaveSummary.TypeValue?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("isEntitled")
        public var isEntitled: Bool?
        public var status: Xero.Payroll.UK.EmployeeStatutoryLeaveSummary.Status?

        public init(
            statutoryLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: Xero.Payroll.UK.EmployeeStatutoryLeaveSummary.TypeValue? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            isEntitled: Bool? = nil,
            status: Xero.Payroll.UK.EmployeeStatutoryLeaveSummary.Status? = nil
        ) {
            self.statutoryLeaveId = statutoryLeaveId
            self.employeeId = employeeId
            self.type = type
            self.startDate = startDate
            self.endDate = endDate
            self.isEntitled = isEntitled
            self.status = status
        }
    }
}

extension Xero.Payroll.UK.EmployeeStatutoryLeaveSummary.TypeValue {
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
            case "BereavementNire": .bereavementNire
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
        case .bereavementNire: "BereavementNire"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.EmployeeStatutoryLeaveSummary.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "In-Progress": .inProgress
            case "Completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .inProgress: "In-Progress"
        case .completed: "Completed"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.EmployeeStatutoryLeaveSummary {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sick
        case adoption
        case maternity
        case paternity
        case sharedparental
        case bereavement
        case neonatalCare
        case bereavementNire
        case other(String)
    }
}

extension Xero.Payroll.UK.EmployeeStatutoryLeaveSummary {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case other(String)
    }
}
