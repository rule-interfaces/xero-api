public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperannuationLine: Hashable, Sendable, JSON.Coded {
        @Named("superannuationTypeID")
        public var superannuationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("displayName")
        public var displayName: String?
        public var amount: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        public var percentage: Double?
        @Named("manualAdjustment")
        public var manualAdjustment: Bool?

        public init(
            superannuationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            displayName: String? = nil,
            amount: Double? = nil,
            fixedAmount: Double? = nil,
            percentage: Double? = nil,
            manualAdjustment: Bool? = nil
        ) {
            self.superannuationTypeId = superannuationTypeId
            self.displayName = displayName
            self.amount = amount
            self.fixedAmount = fixedAmount
            self.percentage = percentage
            self.manualAdjustment = manualAdjustment
        }
    }
}
