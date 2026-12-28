public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        @Named("Code")
        public var code: String
        @Named("InventoryAssetAccountCode")
        public var inventoryAssetAccountCode: String?
        @Named("Name")
        public var name: String?
        @Named("IsSold")
        public var isSold: Bool?
        @Named("IsPurchased")
        public var isPurchased: Bool?
        @Named("Description")
        public var description: String?
        @Named("PurchaseDescription")
        public var purchaseDescription: String?
        @Named("PurchaseDetails")
        public var purchaseDetails: Xero.Accounting.Purchase?
        @Named("SalesDetails")
        public var salesDetails: Xero.Accounting.Purchase?
        @Named("IsTrackedAsInventory")
        public var isTrackedAsInventory: Bool?
        @Named("TotalCostPool")
        public var totalCostPool: Double?
        @Named("QuantityOnHand")
        public var quantityOnHand: Double?
        @Named("QuantityAvailable")
        public var quantityAvailable: Double?
        @Named("QuantityOnBackOrder")
        public var quantityOnBackOrder: Double?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ItemID")
        public var itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("StatusAttributeString")
        public var statusAttributeString: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        public init(
            code: String,
            inventoryAssetAccountCode: String? = nil,
            name: String? = nil,
            isSold: Bool? = nil,
            isPurchased: Bool? = nil,
            description: String? = nil,
            purchaseDescription: String? = nil,
            purchaseDetails: Xero.Accounting.Purchase? = nil,
            salesDetails: Xero.Accounting.Purchase? = nil,
            isTrackedAsInventory: Bool? = nil,
            totalCostPool: Double? = nil,
            quantityOnHand: Double? = nil,
            quantityAvailable: Double? = nil,
            quantityOnBackOrder: Double? = nil,
            updatedDateUtc: String? = nil,
            itemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            statusAttributeString: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.code = code
            self.inventoryAssetAccountCode = inventoryAssetAccountCode
            self.name = name
            self.isSold = isSold
            self.isPurchased = isPurchased
            self.description = description
            self.purchaseDescription = purchaseDescription
            self.purchaseDetails = purchaseDetails
            self.salesDetails = salesDetails
            self.isTrackedAsInventory = isTrackedAsInventory
            self.totalCostPool = totalCostPool
            self.quantityOnHand = quantityOnHand
            self.quantityAvailable = quantityAvailable
            self.quantityOnBackOrder = quantityOnBackOrder
            self.updatedDateUtc = updatedDateUtc
            self.itemId = itemId
            self.statusAttributeString = statusAttributeString
            self.validationErrors = validationErrors
        }
    }
}
