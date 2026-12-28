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
    public struct Employee: Hashable, Sendable, JSON.Coded {
        public var title: String
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var address: Xero.Payroll.UK.Address
        public var gender: Xero.Payroll.UK.Employee.Gender
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var email: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdDateUTC")
        public var createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("niCategory")
        public var niCategory: Xero.Payroll.UK.Employee.NiCategory?
        @Named("niCategories")
        public var niCategories: [Xero.Payroll.UK.NICategory]?
        @Named("nationalInsuranceNumber")
        public var nationalInsuranceNumber: String?
        @Named("isOffPayrollWorker")
        public var isOffPayrollWorker: Bool?
        public var contracts: [Xero.Payroll.UK.Contracts]?

        public init(
            title: String,
            firstName: String,
            lastName: String,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            address: Xero.Payroll.UK.Address,
            gender: Xero.Payroll.UK.Employee.Gender,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            niCategory: Xero.Payroll.UK.Employee.NiCategory? = nil,
            niCategories: [Xero.Payroll.UK.NICategory]? = nil,
            nationalInsuranceNumber: String? = nil,
            isOffPayrollWorker: Bool? = nil,
            contracts: [Xero.Payroll.UK.Contracts]? = nil
        ) {
            self.title = title
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.address = address
            self.gender = gender
            self.employeeId = employeeId
            self.email = email
            self.phoneNumber = phoneNumber
            self.startDate = startDate
            self.endDate = endDate
            self.payrollCalendarId = payrollCalendarId
            self.updatedDateUtc = updatedDateUtc
            self.createdDateUtc = createdDateUtc
            self.niCategory = niCategory
            self.niCategories = niCategories
            self.nationalInsuranceNumber = nationalInsuranceNumber
            self.isOffPayrollWorker = isOffPayrollWorker
            self.contracts = contracts
        }
    }
}

extension Xero.Payroll.UK.Employee.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "M": .m
            case "F": .f
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .m: "M"
        case .f: "F"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.Employee.NiCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "B": .b
            case "C": .c
            case "F": .f
            case "H": .h
            case "I": .i
            case "J": .j
            case "L": .l
            case "M": .m
            case "S": .s
            case "V": .v
            case "X": .x
            case "Z": .z
            case "D": .d
            case "E": .e
            case "K": .k
            case "N": .n
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .b: "B"
        case .c: "C"
        case .f: "F"
        case .h: "H"
        case .i: "I"
        case .j: "J"
        case .l: "L"
        case .m: "M"
        case .s: "S"
        case .v: "V"
        case .x: "X"
        case .z: "Z"
        case .d: "D"
        case .e: "E"
        case .k: "K"
        case .n: "N"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.Employee {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case m
        case f
        case other(String)
    }
}

extension Xero.Payroll.UK.Employee {
    public enum NiCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case f
        case h
        case i
        case j
        case l
        case m
        case s
        case v
        case x
        case z
        case d
        case e
        case k
        case n
        case other(String)
    }
}
