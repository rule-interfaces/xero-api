import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allocations: Hashable, Sendable, JSON.Coded {
        @Named("Allocations")
        public var allocations: [Xero.Accounting.Allocation]?

        public init(allocations: [Xero.Accounting.Allocation]? = nil) {
            self.allocations = allocations
        }
    }
}
