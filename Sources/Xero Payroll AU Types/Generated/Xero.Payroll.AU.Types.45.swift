public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetLine: Hashable, Sendable, JSON.Coded {
        @Named("EarningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TrackingItemID")
        public var trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("NumberOfUnits")
        public var numberOfUnits: [Double]?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?

        public init(
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            numberOfUnits: [Double]? = nil,
            updatedDateUtc: String? = nil
        ) {
            self.earningsRateId = earningsRateId
            self.trackingItemId = trackingItemId
            self.numberOfUnits = numberOfUnits
            self.updatedDateUtc = updatedDateUtc
        }
    }
}
