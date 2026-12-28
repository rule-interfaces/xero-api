public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NICategory: Hashable, Sendable, JSON.Coded {
        @Named("niCategory")
        public var niCategory: Xero.Payroll.UK.NICategory.NiCategory
        @Named("workplacePostcode")
        public var workplacePostcode: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("niCategoryID")
        public var niCategoryId: Double?
        @Named("dateFirstEmployedAsCivilian")
        public var dateFirstEmployedAsCivilian: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            niCategory: Xero.Payroll.UK.NICategory.NiCategory,
            workplacePostcode: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            niCategoryId: Double? = nil,
            dateFirstEmployedAsCivilian: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.niCategory = niCategory
            self.workplacePostcode = workplacePostcode
            self.startDate = startDate
            self.niCategoryId = niCategoryId
            self.dateFirstEmployedAsCivilian = dateFirstEmployedAsCivilian
        }
    }
}

extension Xero.Payroll.UK.NICategory.NiCategory {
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

extension Xero.Payroll.UK.NICategory {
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
