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
    public struct StatementResponse: Hashable, Sendable, JSON.Coded {
        @Named("statementId")
        public var statementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("importedDateTimeUtc")
        public var importedDateTimeUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("importSource")
        public var importSource: String?
        @Named("startBalance")
        public var startBalance: Double?
        @Named("endBalance")
        public var endBalance: Double?
        @Named("indicativeStartBalance")
        public var indicativeStartBalance: Double?
        @Named("indicativeEndBalance")
        public var indicativeEndBalance: Double?
        @Named("statementLines")
        public var statementLines: [Xero.Finance.StatementLineResponse]?

        public init(
            statementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            importedDateTimeUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            importSource: String? = nil,
            startBalance: Double? = nil,
            endBalance: Double? = nil,
            indicativeStartBalance: Double? = nil,
            indicativeEndBalance: Double? = nil,
            statementLines: [Xero.Finance.StatementLineResponse]? = nil
        ) {
            self.statementId = statementId
            self.startDate = startDate
            self.endDate = endDate
            self.importedDateTimeUtc = importedDateTimeUtc
            self.importSource = importSource
            self.startBalance = startBalance
            self.endBalance = endBalance
            self.indicativeStartBalance = indicativeStartBalance
            self.indicativeEndBalance = indicativeEndBalance
            self.statementLines = statementLines
        }
    }
}
