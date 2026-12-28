public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualJournalLine: Hashable, Sendable, JSON.Coded {
        @Named("LineAmount")
        public var lineAmount: Double?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("AccountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Description")
        public var description: String?
        @Named("TaxType")
        public var taxType: String?
        @Named("Tracking")
        public var tracking: [Xero.Accounting.TrackingCategory]?
        @Named("TaxAmount")
        public var taxAmount: Double?
        @Named("IsBlank")
        public var isBlank: Bool?

        public init(
            lineAmount: Double? = nil,
            accountCode: String? = nil,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            description: String? = nil,
            taxType: String? = nil,
            tracking: [Xero.Accounting.TrackingCategory]? = nil,
            taxAmount: Double? = nil,
            isBlank: Bool? = nil
        ) {
            self.lineAmount = lineAmount
            self.accountCode = accountCode
            self.accountId = accountId
            self.description = description
            self.taxType = taxType
            self.tracking = tracking
            self.taxAmount = taxAmount
            self.isBlank = isBlank
        }
    }
}
