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
    public struct SalaryAndWage: Hashable, Sendable, JSON.Coded {
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("numberOfUnitsPerWeek")
        public var numberOfUnitsPerWeek: Double
        @Named("numberOfUnitsPerDay")
        public var numberOfUnitsPerDay: Double
        @Named("effectiveFrom")
        public var effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("annualSalary")
        public var annualSalary: Double
        public var status: Xero.Payroll.NZ.SalaryAndWage.Status
        @Named("paymentType")
        public var paymentType: Xero.Payroll.NZ.SalaryAndWage.PaymentType
        @Named("salaryAndWagesID")
        public var salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("daysPerWeek")
        public var daysPerWeek: Double?
        @Named("workPatternType")
        public var workPatternType: Xero.Payroll.NZ.SalaryAndWage.WorkPatternType?

        public init(
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            numberOfUnitsPerWeek: Double,
            numberOfUnitsPerDay: Double,
            effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            annualSalary: Double,
            status: Xero.Payroll.NZ.SalaryAndWage.Status,
            paymentType: Xero.Payroll.NZ.SalaryAndWage.PaymentType,
            salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            daysPerWeek: Double? = nil,
            workPatternType: Xero.Payroll.NZ.SalaryAndWage.WorkPatternType? = nil
        ) {
            self.earningsRateId = earningsRateId
            self.numberOfUnitsPerWeek = numberOfUnitsPerWeek
            self.numberOfUnitsPerDay = numberOfUnitsPerDay
            self.effectiveFrom = effectiveFrom
            self.annualSalary = annualSalary
            self.status = status
            self.paymentType = paymentType
            self.salaryAndWagesId = salaryAndWagesId
            self.ratePerUnit = ratePerUnit
            self.daysPerWeek = daysPerWeek
            self.workPatternType = workPatternType
        }
    }
}

extension Xero.Payroll.NZ.SalaryAndWage.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Pending": .pending
            case "History": .history
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .pending: "Pending"
        case .history: "History"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.SalaryAndWage.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Salary": .salary
            case "Hourly": .hourly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .salary: "Salary"
        case .hourly: "Hourly"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.SalaryAndWage.WorkPatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DaysAndHours": .daysAndHours
            case "RegularWeek": .regularWeek
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daysAndHours: "DaysAndHours"
        case .regularWeek: "RegularWeek"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.SalaryAndWage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case history
        case other(String)
    }
}

extension Xero.Payroll.NZ.SalaryAndWage {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case salary
        case hourly
        case other(String)
    }
}

extension Xero.Payroll.NZ.SalaryAndWage {
    public enum WorkPatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daysAndHours
        case regularWeek
        case other(String)
    }
}
