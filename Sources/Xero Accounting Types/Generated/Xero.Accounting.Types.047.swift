import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseOrders: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("PurchaseOrders")
        public var purchaseOrders: [Xero.Accounting.PurchaseOrder]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, purchaseOrders: [Xero.Accounting.PurchaseOrder]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.purchaseOrders = purchaseOrders
        }
    }
}
