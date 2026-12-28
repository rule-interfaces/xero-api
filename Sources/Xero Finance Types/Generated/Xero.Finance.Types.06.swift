public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomeByContactResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var total: Double?
        @Named("totalDetail")
        public var totalDetail: Xero.Finance.TotalDetail?
        @Named("totalOther")
        public var totalOther: Xero.Finance.TotalOther?
        public var contacts: [Xero.Finance.ContactDetail]?
        @Named("manualJournals")
        public var manualJournals: Xero.Finance.ManualJournalTotal?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            total: Double? = nil,
            totalDetail: Xero.Finance.TotalDetail? = nil,
            totalOther: Xero.Finance.TotalOther? = nil,
            contacts: [Xero.Finance.ContactDetail]? = nil,
            manualJournals: Xero.Finance.ManualJournalTotal? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.total = total
            self.totalDetail = totalDetail
            self.totalOther = totalOther
            self.contacts = contacts
            self.manualJournals = manualJournals
        }
    }
}
