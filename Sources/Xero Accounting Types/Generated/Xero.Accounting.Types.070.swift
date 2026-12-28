public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        @Named("BudgetID")
        public var budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("CreatedIn")
        public var createdIn: Xero.Accounting.Budget.CreatedIn?
        @Named("Type")
        public var type: Xero.Accounting.Budget.TypeValue?
        @Named("Description")
        public var description: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("BudgetLines")
        public var budgetLines: [Xero.Accounting.BudgetLine]?
        @Named("Tracking")
        public var tracking: [Xero.Accounting.TrackingCategory]?

        public init(
            budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdIn: Xero.Accounting.Budget.CreatedIn? = nil,
            type: Xero.Accounting.Budget.TypeValue? = nil,
            description: String? = nil,
            updatedDateUtc: String? = nil,
            budgetLines: [Xero.Accounting.BudgetLine]? = nil,
            tracking: [Xero.Accounting.TrackingCategory]? = nil
        ) {
            self.budgetId = budgetId
            self.createdIn = createdIn
            self.type = type
            self.description = description
            self.updatedDateUtc = updatedDateUtc
            self.budgetLines = budgetLines
            self.tracking = tracking
        }
    }
}

extension Xero.Accounting.Budget.CreatedIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "XERO_ANALYTICS": .xeroAnalytics
            case "BUDGETS_MANAGER": .budgetsManager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .xeroAnalytics: "XERO_ANALYTICS"
        case .budgetsManager: "BUDGETS_MANAGER"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Budget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OVERALL": .overall
            case "TRACKING": .tracking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .overall: "OVERALL"
        case .tracking: "TRACKING"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Budget {
    public enum CreatedIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xeroAnalytics
        case budgetsManager
        case other(String)
    }
}

extension Xero.Accounting.Budget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overall
        case tracking
        case other(String)
    }
}
