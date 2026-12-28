public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetEarningsLine: Hashable, Sendable, JSON.Coded {
        @Named("earningsLineID")
        public var earningsLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("displayName")
        public var displayName: String?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        public var amount: Double?
        @Named("isLinkedToTimesheet")
        public var isLinkedToTimesheet: Bool?
        @Named("isAverageDailyPayRate")
        public var isAverageDailyPayRate: Bool?
        @Named("isSystemGenerated")
        public var isSystemGenerated: Bool?

        public init(
            earningsLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            displayName: String? = nil,
            ratePerUnit: Double? = nil,
            numberOfUnits: Double? = nil,
            fixedAmount: Double? = nil,
            amount: Double? = nil,
            isLinkedToTimesheet: Bool? = nil,
            isAverageDailyPayRate: Bool? = nil,
            isSystemGenerated: Bool? = nil
        ) {
            self.earningsLineId = earningsLineId
            self.earningsRateId = earningsRateId
            self.displayName = displayName
            self.ratePerUnit = ratePerUnit
            self.numberOfUnits = numberOfUnits
            self.fixedAmount = fixedAmount
            self.amount = amount
            self.isLinkedToTimesheet = isLinkedToTimesheet
            self.isAverageDailyPayRate = isAverageDailyPayRate
            self.isSystemGenerated = isSystemGenerated
        }
    }
}
