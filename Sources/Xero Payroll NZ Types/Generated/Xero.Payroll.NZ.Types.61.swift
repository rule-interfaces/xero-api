import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrossEarningsHistory: Hashable, Sendable, JSON.Coded {
        @Named("daysPaid")
        public var daysPaid: Int32?
        @Named("unpaidWeeks")
        public var unpaidWeeks: Int32?

        public init(daysPaid: Int32? = nil, unpaidWeeks: Int32? = nil) {
            self.daysPaid = daysPaid
            self.unpaidWeeks = unpaidWeeks
        }
    }
}
