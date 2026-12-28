public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CourtOrderLine: Hashable, Sendable, JSON.Coded {
        @Named("courtOrderTypeID")
        public var courtOrderTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var amount: Double?

        public init(courtOrderTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, amount: Double? = nil) {
            self.courtOrderTypeId = courtOrderTypeId
            self.amount = amount
        }
    }
}
