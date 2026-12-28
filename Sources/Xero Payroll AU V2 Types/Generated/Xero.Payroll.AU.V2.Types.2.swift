public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetLine: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("numberOfUnits")
        public var numberOfUnits: Double
        @Named("timesheetLineID")
        public var timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("trackingItemID")
        public var trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            numberOfUnits: Double,
            timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.earningsRateId = earningsRateId
            self.numberOfUnits = numberOfUnits
            self.timesheetLineId = timesheetLineId
            self.trackingItemId = trackingItemId
        }
    }
}
