import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrialBalanceEntry: Hashable, Sendable, JSON.Coded {
        public var value: Double?
        @Named("entryType")
        public var entryType: String?

        public init(value: Double? = nil, entryType: String? = nil) {
            self.value = value
            self.entryType = entryType
        }
    }
}
