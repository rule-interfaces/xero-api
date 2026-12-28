import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Receipts: Hashable, Sendable, JSON.Coded {
        @Named("Receipts")
        public var receipts: [Xero.Accounting.Receipt]?

        public init(receipts: [Xero.Accounting.Receipt]? = nil) {
            self.receipts = receipts
        }
    }
}
