import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxComponent: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Rate")
        public var rate: Double?
        @Named("IsCompound")
        public var isCompound: Bool?
        @Named("IsNonRecoverable")
        public var isNonRecoverable: Bool?

        public init(name: String? = nil, rate: Double? = nil, isCompound: Bool? = nil, isNonRecoverable: Bool? = nil) {
            self.name = name
            self.rate = rate
            self.isCompound = isCompound
            self.isNonRecoverable = isNonRecoverable
        }
    }
}
