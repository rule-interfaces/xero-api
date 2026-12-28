public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTransactionLine: Hashable, Sendable, JSON.Coded {
        @Named("journalNumber")
        public var journalNumber: Int64
        @Named("journalDate")
        public var journalDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var description: String
        public var account: Xero.Account.Data.TransactionAccount
        @Named("netAmount")
        public var netAmount: Xero.Account.Data.LedgerDecimal
        public var source: Xero.Account.Data.LineSource
        @Named("taxRate")
        public var taxRate: Xero.Account.Data.LineTaxRate
        @Named("signedNetAmount")
        public var signedNetAmount: Double?
        @Named("taxAmount")
        public var taxAmount: Xero.Account.Data.LedgerDecimal?
        @Named("signedTaxAmount")
        public var signedTaxAmount: Double?
        @Named("trackingCategories")
        public var trackingCategories: [String: Xero.Account.Data.TrackingItemDetails]?

        public init(
            journalNumber: Int64,
            journalDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            description: String,
            account: Xero.Account.Data.TransactionAccount,
            netAmount: Xero.Account.Data.LedgerDecimal,
            source: Xero.Account.Data.LineSource,
            taxRate: Xero.Account.Data.LineTaxRate,
            signedNetAmount: Double? = nil,
            taxAmount: Xero.Account.Data.LedgerDecimal? = nil,
            signedTaxAmount: Double? = nil,
            trackingCategories: [String: Xero.Account.Data.TrackingItemDetails]? = nil
        ) {
            self.journalNumber = journalNumber
            self.journalDate = journalDate
            self.description = description
            self.account = account
            self.netAmount = netAmount
            self.source = source
            self.taxRate = taxRate
            self.signedNetAmount = signedNetAmount
            self.taxAmount = taxAmount
            self.signedTaxAmount = signedTaxAmount
            self.trackingCategories = trackingCategories
        }
    }
}
