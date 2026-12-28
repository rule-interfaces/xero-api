import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactTotalOther: Hashable, Sendable, JSON.Coded {
        @Named("totalOutstandingAged")
        public var totalOutstandingAged: Double?
        @Named("totalVoided")
        public var totalVoided: Double?
        @Named("totalCredited")
        public var totalCredited: Double?
        @Named("transactionCount")
        public var transactionCount: Int32?

        public init(totalOutstandingAged: Double? = nil, totalVoided: Double? = nil, totalCredited: Double? = nil, transactionCount: Int32? = nil) {
            self.totalOutstandingAged = totalOutstandingAged
            self.totalVoided = totalVoided
            self.totalCredited = totalCredited
            self.transactionCount = transactionCount
        }
    }
}
