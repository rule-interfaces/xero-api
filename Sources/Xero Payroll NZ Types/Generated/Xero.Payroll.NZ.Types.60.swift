import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxSettings: Hashable, Sendable, JSON.Coded {
        @Named("periodUnits")
        public var periodUnits: Double?
        @Named("periodType")
        public var periodType: Xero.Payroll.NZ.TaxSettings.PeriodType?
        @Named("taxCode")
        public var taxCode: Xero.Payroll.NZ.TaxSettings.TaxCode?
        @Named("specialTaxRate")
        public var specialTaxRate: String?
        @Named("lumpSumTaxCode")
        public var lumpSumTaxCode: String?
        @Named("lumpSumAmount")
        public var lumpSumAmount: String?

        public init(
            periodUnits: Double? = nil,
            periodType: Xero.Payroll.NZ.TaxSettings.PeriodType? = nil,
            taxCode: Xero.Payroll.NZ.TaxSettings.TaxCode? = nil,
            specialTaxRate: String? = nil,
            lumpSumTaxCode: String? = nil,
            lumpSumAmount: String? = nil
        ) {
            self.periodUnits = periodUnits
            self.periodType = periodType
            self.taxCode = taxCode
            self.specialTaxRate = specialTaxRate
            self.lumpSumTaxCode = lumpSumTaxCode
            self.lumpSumAmount = lumpSumAmount
        }
    }
}

extension Xero.Payroll.NZ.TaxSettings.PeriodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weeks": .weeks
            case "months": .months
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weeks: "weeks"
        case .months: "months"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.TaxSettings.TaxCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ND": .nd
            case "M": .m
            case "ME": .me
            case "MSL": .msl
            case "MESL": .mesl
            case "SB": .sb
            case "S": .s
            case "SH": .sh
            case "ST": .st
            case "SBSL": .sbsl
            case "SSL": .ssl
            case "SHSL": .shsl
            case "STSL": .stsl
            case "WT": .wt
            case "CAE": .cae
            case "EDW": .edw
            case "NSW": .nsw
            case "STC": .stc
            case "STCSL": .stcsl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nd: "ND"
        case .m: "M"
        case .me: "ME"
        case .msl: "MSL"
        case .mesl: "MESL"
        case .sb: "SB"
        case .s: "S"
        case .sh: "SH"
        case .st: "ST"
        case .sbsl: "SBSL"
        case .ssl: "SSL"
        case .shsl: "SHSL"
        case .stsl: "STSL"
        case .wt: "WT"
        case .cae: "CAE"
        case .edw: "EDW"
        case .nsw: "NSW"
        case .stc: "STC"
        case .stcsl: "STCSL"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.TaxSettings {
    public enum PeriodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weeks
        case months
        case other(String)
    }
}

extension Xero.Payroll.NZ.TaxSettings {
    public enum TaxCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nd
        case m
        case me
        case msl
        case mesl
        case sb
        case s
        case sh
        case st
        case sbsl
        case ssl
        case shsl
        case stsl
        case wt
        case cae
        case edw
        case nsw
        case stc
        case stcsl
        case other(String)
    }
}
