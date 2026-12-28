public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employee: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var address: Xero.Payroll.NZ.Address
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var title: String?
        public var email: String?
        public var gender: Xero.Payroll.NZ.Employee.Gender?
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
        @Named("jobTitle")
        public var jobTitle: String?
        @Named("engagementType")
        public var engagementType: String?
        @Named("fixedTermEndDate")
        public var fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            firstName: String,
            lastName: String,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            address: Xero.Payroll.NZ.Address,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            title: String? = nil,
            email: String? = nil,
            gender: Xero.Payroll.NZ.Employee.Gender? = nil,
            phoneNumber: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            jobTitle: String? = nil,
            engagementType: String? = nil,
            fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.address = address
            self.employeeId = employeeId
            self.title = title
            self.email = email
            self.gender = gender
            self.phoneNumber = phoneNumber
            self.startDate = startDate
            self.endDate = endDate
            self.payrollCalendarId = payrollCalendarId
            self.updatedDateUtc = updatedDateUtc
            self.createdDateUtc = createdDateUtc
            self.jobTitle = jobTitle
            self.engagementType = engagementType
            self.fixedTermEndDate = fixedTermEndDate
        }
    }
}

extension Xero.Payroll.NZ.Employee.Gender {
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

extension Xero.Payroll.NZ.Employee {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case m
        case f
        case other(String)
    }
}
