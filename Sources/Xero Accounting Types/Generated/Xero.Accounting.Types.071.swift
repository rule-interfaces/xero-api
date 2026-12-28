import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CISSetting: Hashable, Sendable, JSON.Coded {
        @Named("CISEnabled")
        public var cisEnabled: Bool?
        @Named("Rate")
        public var rate: Double?

        public init(cisEnabled: Bool? = nil, rate: Double? = nil) {
            self.cisEnabled = cisEnabled
            self.rate = rate
        }
    }
}
