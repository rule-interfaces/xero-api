public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetEarningsLine: Hashable, Sendable, JSON.Coded {
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        public var amount: Double?
        @Named("isLinkedToTimesheet")
        public var isLinkedToTimesheet: Bool?

        public init(
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            numberOfUnits: Double? = nil,
            fixedAmount: Double? = nil,
            amount: Double? = nil,
            isLinkedToTimesheet: Bool? = nil
        ) {
            self.earningsRateId = earningsRateId
            self.ratePerUnit = ratePerUnit
            self.numberOfUnits = numberOfUnits
            self.fixedAmount = fixedAmount
            self.amount = amount
            self.isLinkedToTimesheet = isLinkedToTimesheet
        }
    }
}
