import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactTotalDetail: Hashable, Sendable, JSON.Coded {
        @Named("totalPaid")
        public var totalPaid: Double?
        @Named("totalOutstanding")
        public var totalOutstanding: Double?
        @Named("totalCreditedUnApplied")
        public var totalCreditedUnApplied: Double?

        public init(totalPaid: Double? = nil, totalOutstanding: Double? = nil, totalCreditedUnApplied: Double? = nil) {
            self.totalPaid = totalPaid
            self.totalOutstanding = totalOutstanding
            self.totalCreditedUnApplied = totalCreditedUnApplied
        }
    }
}
