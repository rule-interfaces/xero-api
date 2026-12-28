public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementLinesResponse: Hashable, Sendable, JSON.Coded {
        @Named("unreconciledAmountPos")
        public var unreconciledAmountPos: Double?
        @Named("unreconciledAmountNeg")
        public var unreconciledAmountNeg: Double?
        @Named("unreconciledLines")
        public var unreconciledLines: Int32?
        @Named("avgDaysUnreconciledPos")
        public var avgDaysUnreconciledPos: Double?
        @Named("avgDaysUnreconciledNeg")
        public var avgDaysUnreconciledNeg: Double?
        @Named("earliestUnreconciledTransaction")
        public var earliestUnreconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("latestUnreconciledTransaction")
        public var latestUnreconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("deletedAmount")
        public var deletedAmount: Double?
        @Named("totalAmount")
        public var totalAmount: Double?
        @Named("dataSource")
        public var dataSource: Xero.Finance.DataSourceResponse?
        @Named("earliestReconciledTransaction")
        public var earliestReconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("latestReconciledTransaction")
        public var latestReconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("reconciledAmountPos")
        public var reconciledAmountPos: Double?
        @Named("reconciledAmountNeg")
        public var reconciledAmountNeg: Double?
        @Named("reconciledLines")
        public var reconciledLines: Int32?
        @Named("totalAmountPos")
        public var totalAmountPos: Double?
        @Named("totalAmountNeg")
        public var totalAmountNeg: Double?

        public init(
            unreconciledAmountPos: Double? = nil,
            unreconciledAmountNeg: Double? = nil,
            unreconciledLines: Int32? = nil,
            avgDaysUnreconciledPos: Double? = nil,
            avgDaysUnreconciledNeg: Double? = nil,
            earliestUnreconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            latestUnreconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            deletedAmount: Double? = nil,
            totalAmount: Double? = nil,
            dataSource: Xero.Finance.DataSourceResponse? = nil,
            earliestReconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            latestReconciledTransaction: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            reconciledAmountPos: Double? = nil,
            reconciledAmountNeg: Double? = nil,
            reconciledLines: Int32? = nil,
            totalAmountPos: Double? = nil,
            totalAmountNeg: Double? = nil
        ) {
            self.unreconciledAmountPos = unreconciledAmountPos
            self.unreconciledAmountNeg = unreconciledAmountNeg
            self.unreconciledLines = unreconciledLines
            self.avgDaysUnreconciledPos = avgDaysUnreconciledPos
            self.avgDaysUnreconciledNeg = avgDaysUnreconciledNeg
            self.earliestUnreconciledTransaction = earliestUnreconciledTransaction
            self.latestUnreconciledTransaction = latestUnreconciledTransaction
            self.deletedAmount = deletedAmount
            self.totalAmount = totalAmount
            self.dataSource = dataSource
            self.earliestReconciledTransaction = earliestReconciledTransaction
            self.latestReconciledTransaction = latestReconciledTransaction
            self.reconciledAmountPos = reconciledAmountPos
            self.reconciledAmountNeg = reconciledAmountNeg
            self.reconciledLines = reconciledLines
            self.totalAmountPos = totalAmountPos
            self.totalAmountNeg = totalAmountNeg
        }
    }
}
