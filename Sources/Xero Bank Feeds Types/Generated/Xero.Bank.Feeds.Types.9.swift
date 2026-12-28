public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Bank.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementLine: Hashable, Sendable, JSON.Coded {
        @Named("postedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var description: String?
        public var amount: Double?
        @Named("creditDebitIndicator")
        public var creditDebitIndicator: Xero.Bank.Feeds.StatementLine.CreditDebitIndicator?
        @Named("transactionId")
        public var transactionId: String?
        @Named("payeeName")
        public var payeeName: String?
        public var reference: String?
        @Named("chequeNumber")
        public var chequeNumber: String?
        @Named("transactionType")
        public var transactionType: String?

        public init(
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            description: String? = nil,
            amount: Double? = nil,
            creditDebitIndicator: Xero.Bank.Feeds.StatementLine.CreditDebitIndicator? = nil,
            transactionId: String? = nil,
            payeeName: String? = nil,
            reference: String? = nil,
            chequeNumber: String? = nil,
            transactionType: String? = nil
        ) {
            self.postedDate = postedDate
            self.description = description
            self.amount = amount
            self.creditDebitIndicator = creditDebitIndicator
            self.transactionId = transactionId
            self.payeeName = payeeName
            self.reference = reference
            self.chequeNumber = chequeNumber
            self.transactionType = transactionType
        }
    }
}

extension Xero.Bank.Feeds.StatementLine.CreditDebitIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.StatementLine {
    public enum CreditDebitIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case other(String)
    }
}
