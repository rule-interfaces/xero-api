public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Assets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookDepreciationSetting: Hashable, Sendable, JSON.Coded {
        @Named("depreciationMethod")
        public var depreciationMethod: Xero.Assets.BookDepreciationSetting.DepreciationMethod?
        @Named("averagingMethod")
        public var averagingMethod: Xero.Assets.BookDepreciationSetting.AveragingMethod?
        @Named("depreciationRate")
        public var depreciationRate: Double?
        @Named("effectiveLifeYears")
        public var effectiveLifeYears: Int64?
        @Named("depreciationCalculationMethod")
        public var depreciationCalculationMethod: Xero.Assets.BookDepreciationSetting.DepreciationCalculationMethod?
        @Named("depreciableObjectId")
        public var depreciableObjectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("depreciableObjectType")
        public var depreciableObjectType: String?
        @Named("bookEffectiveDateOfChangeId")
        public var bookEffectiveDateOfChangeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            depreciationMethod: Xero.Assets.BookDepreciationSetting.DepreciationMethod? = nil,
            averagingMethod: Xero.Assets.BookDepreciationSetting.AveragingMethod? = nil,
            depreciationRate: Double? = nil,
            effectiveLifeYears: Int64? = nil,
            depreciationCalculationMethod: Xero.Assets.BookDepreciationSetting.DepreciationCalculationMethod? = nil,
            depreciableObjectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            depreciableObjectType: String? = nil,
            bookEffectiveDateOfChangeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.depreciationMethod = depreciationMethod
            self.averagingMethod = averagingMethod
            self.depreciationRate = depreciationRate
            self.effectiveLifeYears = effectiveLifeYears
            self.depreciationCalculationMethod = depreciationCalculationMethod
            self.depreciableObjectId = depreciableObjectId
            self.depreciableObjectType = depreciableObjectType
            self.bookEffectiveDateOfChangeId = bookEffectiveDateOfChangeId
        }
    }
}

extension Xero.Assets.BookDepreciationSetting.DepreciationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NoDepreciation": .noDepreciation
            case "StraightLine": .straightLine
            case "DiminishingValue100": .diminishingValue100
            case "DiminishingValue150": .diminishingValue150
            case "DiminishingValue200": .diminishingValue200
            case "FullDepreciation": .fullDepreciation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noDepreciation: "NoDepreciation"
        case .straightLine: "StraightLine"
        case .diminishingValue100: "DiminishingValue100"
        case .diminishingValue150: "DiminishingValue150"
        case .diminishingValue200: "DiminishingValue200"
        case .fullDepreciation: "FullDepreciation"
        case .other(let value): value
        }
    }
}

extension Xero.Assets.BookDepreciationSetting.AveragingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FullMonth": .fullMonth
            case "ActualDays": .actualDays
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullMonth: "FullMonth"
        case .actualDays: "ActualDays"
        case .other(let value): value
        }
    }
}

extension Xero.Assets.BookDepreciationSetting.DepreciationCalculationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Rate": .rate
            case "Life": .life
            case "None": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rate: "Rate"
        case .life: "Life"
        case .none: "None"
        case .other(let value): value
        }
    }
}

extension Xero.Assets.BookDepreciationSetting {
    public enum DepreciationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noDepreciation
        case straightLine
        case diminishingValue100
        case diminishingValue150
        case diminishingValue200
        case fullDepreciation
        case other(String)
    }
}

extension Xero.Assets.BookDepreciationSetting {
    public enum AveragingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullMonth
        case actualDays
        case other(String)
    }
}

extension Xero.Assets.BookDepreciationSetting {
    public enum DepreciationCalculationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rate
        case life
        case none
        case other(String)
    }
}
