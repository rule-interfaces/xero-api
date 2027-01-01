public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Assets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookDepreciationDetail: Hashable, Sendable, JSON.Coded {
        @Named("currentCapitalGain")
        public var currentCapitalGain: Double?
        @Named("currentGainLoss")
        public var currentGainLoss: Double?
        @Named("depreciationStartDate")
        public var depreciationStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("costLimit")
        public var costLimit: Double?
        @Named("residualValue")
        public var residualValue: Double?
        @Named("priorAccumDepreciationAmount")
        public var priorAccumDepreciationAmount: Double?
        @Named("currentAccumDepreciationAmount")
        public var currentAccumDepreciationAmount: Double?
        @Named("businessUseCapitalGain")
        public var businessUseCapitalGain: JSON.Decimal?
        @Named("businessUseCurrentGainLoss")
        public var businessUseCurrentGainLoss: JSON.Decimal?
        @Named("privateUseCapitalGain")
        public var privateUseCapitalGain: JSON.Decimal?
        @Named("privateUseCurrentGainLoss")
        public var privateUseCurrentGainLoss: JSON.Decimal?
        @Named("initialDeductionPercentage")
        public var initialDeductionPercentage: JSON.Decimal?

        public init(
            currentCapitalGain: Double? = nil,
            currentGainLoss: Double? = nil,
            depreciationStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            costLimit: Double? = nil,
            residualValue: Double? = nil,
            priorAccumDepreciationAmount: Double? = nil,
            currentAccumDepreciationAmount: Double? = nil,
            businessUseCapitalGain: JSON.Decimal? = nil,
            businessUseCurrentGainLoss: JSON.Decimal? = nil,
            privateUseCapitalGain: JSON.Decimal? = nil,
            privateUseCurrentGainLoss: JSON.Decimal? = nil,
            initialDeductionPercentage: JSON.Decimal? = nil
        ) {
            self.currentCapitalGain = currentCapitalGain
            self.currentGainLoss = currentGainLoss
            self.depreciationStartDate = depreciationStartDate
            self.costLimit = costLimit
            self.residualValue = residualValue
            self.priorAccumDepreciationAmount = priorAccumDepreciationAmount
            self.currentAccumDepreciationAmount = currentAccumDepreciationAmount
            self.businessUseCapitalGain = businessUseCapitalGain
            self.businessUseCurrentGainLoss = businessUseCurrentGainLoss
            self.privateUseCapitalGain = privateUseCapitalGain
            self.privateUseCurrentGainLoss = privateUseCurrentGainLoss
            self.initialDeductionPercentage = initialDeductionPercentage
        }
    }
}
