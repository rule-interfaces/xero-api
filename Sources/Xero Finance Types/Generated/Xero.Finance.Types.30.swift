public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementLineResponse: Hashable, Sendable, JSON.Coded {
        @Named("statementLineId")
        public var statementLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("postedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var payee: String?
        public var reference: String?
        public var notes: String?
        @Named("chequeNo")
        public var chequeNo: String?
        public var amount: Double?
        @Named("transactionDate")
        public var transactionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var type: String?
        @Named("isReconciled")
        public var isReconciled: Bool?
        @Named("isDuplicate")
        public var isDuplicate: Bool?
        @Named("isDeleted")
        public var isDeleted: Bool?
        public var payments: [Xero.Finance.PaymentResponse]?
        @Named("bankTransactions")
        public var bankTransactions: [Xero.Finance.BankTransactionResponse]?

        public init(
            statementLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            payee: String? = nil,
            reference: String? = nil,
            notes: String? = nil,
            chequeNo: String? = nil,
            amount: Double? = nil,
            transactionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            type: String? = nil,
            isReconciled: Bool? = nil,
            isDuplicate: Bool? = nil,
            isDeleted: Bool? = nil,
            payments: [Xero.Finance.PaymentResponse]? = nil,
            bankTransactions: [Xero.Finance.BankTransactionResponse]? = nil
        ) {
            self.statementLineId = statementLineId
            self.postedDate = postedDate
            self.payee = payee
            self.reference = reference
            self.notes = notes
            self.chequeNo = chequeNo
            self.amount = amount
            self.transactionDate = transactionDate
            self.type = type
            self.isReconciled = isReconciled
            self.isDuplicate = isDuplicate
            self.isDeleted = isDeleted
            self.payments = payments
            self.bankTransactions = bankTransactions
        }
    }
}
