public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperFund: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Xero.Payroll.AU.SuperFund.TypeValue
        @Named("SuperFundID")
        public var superFundId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("ABN")
        public var abn: String?
        @Named("BSB")
        public var bsb: String?
        @Named("AccountNumber")
        public var accountNumber: String?
        @Named("AccountName")
        public var accountName: String?
        @Named("ElectronicServiceAddress")
        public var electronicServiceAddress: String?
        @Named("EmployerNumber")
        public var employerNumber: String?
        @Named("SPIN")
        public var spin: String?
        @Named("USI")
        public var usi: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Payroll.AU.ValidationError]?

        public init(
            type: Xero.Payroll.AU.SuperFund.TypeValue,
            superFundId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            abn: String? = nil,
            bsb: String? = nil,
            accountNumber: String? = nil,
            accountName: String? = nil,
            electronicServiceAddress: String? = nil,
            employerNumber: String? = nil,
            spin: String? = nil,
            usi: String? = nil,
            updatedDateUtc: String? = nil,
            validationErrors: [Xero.Payroll.AU.ValidationError]? = nil
        ) {
            self.type = type
            self.superFundId = superFundId
            self.name = name
            self.abn = abn
            self.bsb = bsb
            self.accountNumber = accountNumber
            self.accountName = accountName
            self.electronicServiceAddress = electronicServiceAddress
            self.employerNumber = employerNumber
            self.spin = spin
            self.usi = usi
            self.updatedDateUtc = updatedDateUtc
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Payroll.AU.SuperFund.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGULATED": .regulated
            case "SMSF": .smsf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regulated: "REGULATED"
        case .smsf: "SMSF"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.SuperFund {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regulated
        case smsf
        case other(String)
    }
}
