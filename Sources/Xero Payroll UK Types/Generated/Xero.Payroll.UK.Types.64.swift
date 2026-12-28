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
    public struct Employment: Hashable, Sendable, JSON.Coded {
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("employeeNumber")
        public var employeeNumber: String
        @Named("niCategories")
        public var niCategories: [Xero.Payroll.UK.NICategory]
        @Named("niCategory")
        public var niCategory: Xero.Payroll.UK.Employment.NiCategory?
        public var contracts: [Xero.Payroll.UK.Contracts]?

        public init(
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            employeeNumber: String,
            niCategories: [Xero.Payroll.UK.NICategory],
            niCategory: Xero.Payroll.UK.Employment.NiCategory? = nil,
            contracts: [Xero.Payroll.UK.Contracts]? = nil
        ) {
            self.payrollCalendarId = payrollCalendarId
            self.startDate = startDate
            self.employeeNumber = employeeNumber
            self.niCategories = niCategories
            self.niCategory = niCategory
            self.contracts = contracts
        }
    }
}

extension Xero.Payroll.UK.Employment.NiCategory {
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

extension Xero.Payroll.UK.Employment {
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
