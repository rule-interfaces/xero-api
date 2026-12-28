public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentStatementResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("startBalance")
        public var startBalance: Double?
        @Named("endBalance")
        public var endBalance: Double?
        @Named("importedDateTimeUtc")
        public var importedDateTimeUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("importSourceType")
        public var importSourceType: String?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            startBalance: Double? = nil,
            endBalance: Double? = nil,
            importedDateTimeUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            importSourceType: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.startBalance = startBalance
            self.endBalance = endBalance
            self.importedDateTimeUtc = importedDateTimeUtc
            self.importSourceType = importSourceType
        }
    }
}
