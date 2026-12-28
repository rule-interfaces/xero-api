public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankTransfer: Hashable, Sendable, JSON.Coded {
        @Named("FromBankAccount")
        public var fromBankAccount: Xero.Accounting.Account
        @Named("ToBankAccount")
        public var toBankAccount: Xero.Accounting.Account
        @Named("Amount")
        public var amount: Double
        @Named("Date")
        public var date: String?
        @Named("BankTransferID")
        public var bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("CurrencyRate")
        public var currencyRate: Double?
        @Named("FromBankTransactionID")
        public var fromBankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ToBankTransactionID")
        public var toBankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("FromIsReconciled")
        public var fromIsReconciled: Bool?
        @Named("ToIsReconciled")
        public var toIsReconciled: Bool?
        @Named("Reference")
        public var reference: String?
        @Named("HasAttachments")
        public var hasAttachments: Bool?
        @Named("CreatedDateUTC")
        public var createdDateUtc: String?
        @Named("Status")
        public var status: Xero.Accounting.BankTransfer.Status?
        @Named("FromTracking")
        public var fromTracking: [Xero.Accounting.TrackingReference]?
        @Named("ToTracking")
        public var toTracking: [Xero.Accounting.TrackingReference]?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        @inline(never)
        public init(
            fromBankAccount: Xero.Accounting.Account,
            toBankAccount: Xero.Accounting.Account,
            amount: Double,
            date: String? = nil,
            bankTransferId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currencyRate: Double? = nil,
            fromBankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            toBankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            fromIsReconciled: Bool? = nil,
            toIsReconciled: Bool? = nil,
            reference: String? = nil,
            hasAttachments: Bool? = nil,
            createdDateUtc: String? = nil,
            status: Xero.Accounting.BankTransfer.Status? = nil,
            fromTracking: [Xero.Accounting.TrackingReference]? = nil,
            toTracking: [Xero.Accounting.TrackingReference]? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.fromBankAccount = fromBankAccount
            self.toBankAccount = toBankAccount
            self.amount = amount
            self.date = date
            self.bankTransferId = bankTransferId
            self.currencyRate = currencyRate
            self.fromBankTransactionId = fromBankTransactionId
            self.toBankTransactionId = toBankTransactionId
            self.fromIsReconciled = fromIsReconciled
            self.toIsReconciled = toIsReconciled
            self.reference = reference
            self.hasAttachments = hasAttachments
            self.createdDateUtc = createdDateUtc
            self.status = status
            self.fromTracking = fromTracking
            self.toTracking = toTracking
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Accounting.BankTransfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHORISED": .authorised
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "AUTHORISED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.BankTransfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case deleted
        case other(String)
    }
}
