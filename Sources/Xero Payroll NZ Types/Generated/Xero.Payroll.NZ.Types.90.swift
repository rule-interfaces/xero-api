public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        @Named("accountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: Xero.Payroll.NZ.Account.TypeValue?
        public var code: String?
        public var name: String?

        public init(accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, type: Xero.Payroll.NZ.Account.TypeValue? = nil, code: String? = nil, name: String? = nil) {
            self.accountId = accountId
            self.type = type
            self.code = code
            self.name = name
        }
    }
}

extension Xero.Payroll.NZ.Account.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYELIABILITY": .payeliability
            case "WAGESPAYABLE": .wagespayable
            case "WAGESEXPENSE": .wagesexpense
            case "BANK": .bank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payeliability: "PAYELIABILITY"
        case .wagespayable: "WAGESPAYABLE"
        case .wagesexpense: "WAGESEXPENSE"
        case .bank: "BANK"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.Account {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payeliability
        case wagespayable
        case wagesexpense
        case bank
        case other(String)
    }
}
