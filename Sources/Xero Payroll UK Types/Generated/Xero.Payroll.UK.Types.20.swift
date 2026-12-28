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
    public struct Contracts: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("employmentStatus")
        public var employmentStatus: Xero.Payroll.UK.Contracts.EmploymentStatus
        @Named("contractType")
        public var contractType: Xero.Payroll.UK.Contracts.ContractType
        @Named("publicKey")
        public var publicKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("isFixedTerm")
        public var isFixedTerm: Bool?
        @Named("fixedTermEndDate")
        public var fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("developmentalRoleDetails")
        public var developmentalRoleDetails: Xero.Payroll.UK.DevelopmentalRoleDetails?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            employmentStatus: Xero.Payroll.UK.Contracts.EmploymentStatus,
            contractType: Xero.Payroll.UK.Contracts.ContractType,
            publicKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isFixedTerm: Bool? = nil,
            fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            developmentalRoleDetails: Xero.Payroll.UK.DevelopmentalRoleDetails? = nil
        ) {
            self.startDate = startDate
            self.employmentStatus = employmentStatus
            self.contractType = contractType
            self.publicKey = publicKey
            self.isFixedTerm = isFixedTerm
            self.fixedTermEndDate = fixedTermEndDate
            self.developmentalRoleDetails = developmentalRoleDetails
        }
    }
}

extension Xero.Payroll.UK.Contracts.EmploymentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Employee": .employee
            case "Worker": .worker
            case "Unspecified": .unspecified
            case "OffPayrollWorker": .offPayrollWorker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .employee: "Employee"
        case .worker: "Worker"
        case .unspecified: "Unspecified"
        case .offPayrollWorker: "OffPayrollWorker"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.Contracts.ContractType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FullTime": .fullTime
            case "PartTime": .partTime
            case "ZeroHour": .zeroHour
            case "Unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullTime: "FullTime"
        case .partTime: "PartTime"
        case .zeroHour: "ZeroHour"
        case .unspecified: "Unspecified"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.Contracts {
    public enum EmploymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case employee
        case worker
        case unspecified
        case offPayrollWorker
        case other(String)
    }
}

extension Xero.Payroll.UK.Contracts {
    public enum ContractType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTime
        case partTime
        case zeroHour
        case unspecified
        case other(String)
    }
}
