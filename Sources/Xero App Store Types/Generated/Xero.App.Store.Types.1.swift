public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.App.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageRecord: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32
        @Named("subscriptionId")
        public var subscriptionId: String
        @Named("subscriptionItemId")
        public var subscriptionItemId: String
        @Named("testMode")
        public var testMode: Bool
        @Named("recordedAt")
        public var recordedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("usageRecordId")
        public var usageRecordId: String
        @Named("pricePerUnit")
        public var pricePerUnit: JSON.Decimal
        @Named("productId")
        public var productId: String

        public init(
            quantity: Int32,
            subscriptionId: String,
            subscriptionItemId: String,
            testMode: Bool,
            recordedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            usageRecordId: String,
            pricePerUnit: JSON.Decimal,
            productId: String
        ) {
            self.quantity = quantity
            self.subscriptionId = subscriptionId
            self.subscriptionItemId = subscriptionItemId
            self.testMode = testMode
            self.recordedAt = recordedAt
            self.usageRecordId = usageRecordId
            self.pricePerUnit = pricePerUnit
            self.productId = productId
        }
    }
}
