public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        @Named("AccountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Type")
        public var type: Xero.Payroll.AU.Account.TypeValue?
        @Named("Code")
        public var code: String?
        @Named("Name")
        public var name: String?

        public init(accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, type: Xero.Payroll.AU.Account.TypeValue? = nil, code: String? = nil, name: String? = nil) {
            self.accountId = accountId
            self.type = type
            self.code = code
            self.name = name
        }
    }
}

extension Xero.Payroll.AU.Account.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK": .bank
            case "CURRENT": .current
            case "CURRLIAB": .currliab
            case "DEPRECIATN": .depreciatn
            case "DIRECTCOSTS": .directcosts
            case "EQUITY": .equity
            case "EXPENSE": .expense
            case "FIXED": .fixed
            case "INVENTORY": .inventory
            case "LIABILITY": .liability
            case "NONCURRENT": .noncurrent
            case "OTHERINCOME": .otherincome
            case "OVERHEADS": .overheads
            case "PREPAYMENT": .prepayment
            case "REVENUE": .revenue
            case "SALES": .sales
            case "TERMLIAB": .termliab
            case "PAYGLIABILITY": .paygliability
            case "PAYG": .payg
            case "SUPERANNUATIONEXPENSE": .superannuationexpense
            case "SUPERANNUATIONLIABILITY": .superannuationliability
            case "WAGESEXPENSE": .wagesexpense
            case "WAGESPAYABLELIABILITY": .wagespayableliability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "BANK"
        case .current: "CURRENT"
        case .currliab: "CURRLIAB"
        case .depreciatn: "DEPRECIATN"
        case .directcosts: "DIRECTCOSTS"
        case .equity: "EQUITY"
        case .expense: "EXPENSE"
        case .fixed: "FIXED"
        case .inventory: "INVENTORY"
        case .liability: "LIABILITY"
        case .noncurrent: "NONCURRENT"
        case .otherincome: "OTHERINCOME"
        case .overheads: "OVERHEADS"
        case .prepayment: "PREPAYMENT"
        case .revenue: "REVENUE"
        case .sales: "SALES"
        case .termliab: "TERMLIAB"
        case .paygliability: "PAYGLIABILITY"
        case .payg: "PAYG"
        case .superannuationexpense: "SUPERANNUATIONEXPENSE"
        case .superannuationliability: "SUPERANNUATIONLIABILITY"
        case .wagesexpense: "WAGESEXPENSE"
        case .wagespayableliability: "WAGESPAYABLELIABILITY"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.Account {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case current
        case currliab
        case depreciatn
        case directcosts
        case equity
        case expense
        case fixed
        case inventory
        case liability
        case noncurrent
        case otherincome
        case overheads
        case prepayment
        case revenue
        case sales
        case termliab
        case paygliability
        case payg
        case superannuationexpense
        case superannuationliability
        case wagesexpense
        case wagespayableliability
        case other(String)
    }
}
