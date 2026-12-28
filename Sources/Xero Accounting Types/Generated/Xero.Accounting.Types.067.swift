public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItem: Hashable, Sendable, JSON.Coded {
        @Named("LineItemID")
        public var lineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Description")
        public var description: String?
        @Named("Quantity")
        public var quantity: Double?
        @Named("UnitAmount")
        public var unitAmount: Double?
        @Named("ItemCode")
        public var itemCode: String?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("AccountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TaxType")
        public var taxType: String?
        @Named("TaxAmount")
        public var taxAmount: Double?
        @Named("Item")
        public var item: Xero.Accounting.LineItemItem?
        @Named("LineAmount")
        public var lineAmount: Double?
        @Named("Tracking")
        public var tracking: [Xero.Accounting.LineItemTracking]?
        @Named("DiscountRate")
        public var discountRate: Double?
        @Named("DiscountAmount")
        public var discountAmount: Double?
        @Named("RepeatingInvoiceID")
        public var repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Taxability")
        public var taxability: Xero.Accounting.LineItem.Taxability?
        @Named("SalesTaxCodeId")
        public var salesTaxCodeId: Double?
        @Named("TaxBreakdown")
        public var taxBreakdown: [Xero.Accounting.TaxBreakdownComponent]?

        public init(
            lineItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            description: String? = nil,
            quantity: Double? = nil,
            unitAmount: Double? = nil,
            itemCode: String? = nil,
            accountCode: String? = nil,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            taxType: String? = nil,
            taxAmount: Double? = nil,
            item: Xero.Accounting.LineItemItem? = nil,
            lineAmount: Double? = nil,
            tracking: [Xero.Accounting.LineItemTracking]? = nil,
            discountRate: Double? = nil,
            discountAmount: Double? = nil,
            repeatingInvoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            taxability: Xero.Accounting.LineItem.Taxability? = nil,
            salesTaxCodeId: Double? = nil,
            taxBreakdown: [Xero.Accounting.TaxBreakdownComponent]? = nil
        ) {
            self.lineItemId = lineItemId
            self.description = description
            self.quantity = quantity
            self.unitAmount = unitAmount
            self.itemCode = itemCode
            self.accountCode = accountCode
            self.accountId = accountId
            self.taxType = taxType
            self.taxAmount = taxAmount
            self.item = item
            self.lineAmount = lineAmount
            self.tracking = tracking
            self.discountRate = discountRate
            self.discountAmount = discountAmount
            self.repeatingInvoiceId = repeatingInvoiceId
            self.taxability = taxability
            self.salesTaxCodeId = salesTaxCodeId
            self.taxBreakdown = taxBreakdown
        }
    }
}

extension Xero.Accounting.LineItem.Taxability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TAXABLE": .taxable
            case "NON_TAXABLE": .nonTaxable
            case "EXEMPT": .exempt
            case "PART_TAXABLE": .partTaxable
            case "NOT_APPLICABLE": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxable: "TAXABLE"
        case .nonTaxable: "NON_TAXABLE"
        case .exempt: "EXEMPT"
        case .partTaxable: "PART_TAXABLE"
        case .notApplicable: "NOT_APPLICABLE"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.LineItem {
    public enum Taxability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxable
        case nonTaxable
        case exempt
        case partTaxable
        case notApplicable
        case other(String)
    }
}
