public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchPayment: Hashable, Sendable, JSON.Coded {
        @Named("Account")
        public var account: Xero.Accounting.Account?
        @Named("Reference")
        public var reference: String?
        @Named("Particulars")
        public var particulars: String?
        @Named("Code")
        public var code: String?
        @Named("Details")
        public var details: String?
        @Named("Narrative")
        public var narrative: String?
        @Named("BatchPaymentID")
        public var batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("DateString")
        public var dateString: String?
        @Named("Date")
        public var date: String?
        @Named("Amount")
        public var amount: Double?
        @Named("Payments")
        public var payments: [Xero.Accounting.Payment]?
        @Named("Type")
        public var type: Xero.Accounting.BatchPayment.TypeValue?
        @Named("Status")
        public var status: Xero.Accounting.BatchPayment.Status?
        @Named("TotalAmount")
        public var totalAmount: Double?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("IsReconciled")
        public var isReconciled: Bool?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        public init(
            account: Xero.Accounting.Account? = nil,
            reference: String? = nil,
            particulars: String? = nil,
            code: String? = nil,
            details: String? = nil,
            narrative: String? = nil,
            batchPaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            dateString: String? = nil,
            date: String? = nil,
            amount: Double? = nil,
            payments: [Xero.Accounting.Payment]? = nil,
            type: Xero.Accounting.BatchPayment.TypeValue? = nil,
            status: Xero.Accounting.BatchPayment.Status? = nil,
            totalAmount: Double? = nil,
            updatedDateUtc: String? = nil,
            isReconciled: Bool? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.account = account
            self.reference = reference
            self.particulars = particulars
            self.code = code
            self.details = details
            self.narrative = narrative
            self.batchPaymentId = batchPaymentId
            self.dateString = dateString
            self.date = date
            self.amount = amount
            self.payments = payments
            self.type = type
            self.status = status
            self.totalAmount = totalAmount
            self.updatedDateUtc = updatedDateUtc
            self.isReconciled = isReconciled
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Accounting.BatchPayment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYBATCH": .paybatch
            case "RECBATCH": .recbatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paybatch: "PAYBATCH"
        case .recbatch: "RECBATCH"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.BatchPayment.Status {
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

extension Xero.Accounting.BatchPayment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paybatch
        case recbatch
        case other(String)
    }
}

extension Xero.Accounting.BatchPayment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case deleted
        case other(String)
    }
}
