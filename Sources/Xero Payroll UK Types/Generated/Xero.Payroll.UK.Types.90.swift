public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        @Named("accountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: Xero.Payroll.UK.Account.TypeValue?
        public var code: String?
        public var name: String?

        public init(accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, type: Xero.Payroll.UK.Account.TypeValue? = nil, code: String? = nil, name: String? = nil) {
            self.accountId = accountId
            self.type = type
            self.code = code
            self.name = name
        }
    }
}

extension Xero.Payroll.UK.Account.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK": .bank
            case "EMPLOYERSNIC": .employersnic
            case "NICLIABILITY": .nicliability
            case "PAYEECONTRIBUTION": .payeecontribution
            case "PAYELIABILITY": .payeliability
            case "WAGESPAYABLE": .wagespayable
            case "WAGESEXPENSE": .wagesexpense
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "BANK"
        case .employersnic: "EMPLOYERSNIC"
        case .nicliability: "NICLIABILITY"
        case .payeecontribution: "PAYEECONTRIBUTION"
        case .payeliability: "PAYELIABILITY"
        case .wagespayable: "WAGESPAYABLE"
        case .wagesexpense: "WAGESEXPENSE"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.Account {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case employersnic
        case nicliability
        case payeecontribution
        case payeliability
        case wagespayable
        case wagesexpense
        case other(String)
    }
}
