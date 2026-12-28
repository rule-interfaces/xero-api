import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalOther: Hashable, Sendable, JSON.Coded {
        @Named("totalOutstandingAged")
        public var totalOutstandingAged: Double?
        @Named("totalVoided")
        public var totalVoided: Double?
        @Named("totalCredited")
        public var totalCredited: Double?

        public init(totalOutstandingAged: Double? = nil, totalVoided: Double? = nil, totalCredited: Double? = nil) {
            self.totalOutstandingAged = totalOutstandingAged
            self.totalVoided = totalVoided
            self.totalCredited = totalCredited
        }
    }
}
