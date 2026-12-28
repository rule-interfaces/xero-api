public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatutoryDeductionLine: Hashable, Sendable, JSON.Coded {
        @Named("statutoryDeductionTypeID")
        public var statutoryDeductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var amount: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        @Named("manualAdjustment")
        public var manualAdjustment: Bool?

        public init(statutoryDeductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, amount: Double? = nil, fixedAmount: Double? = nil, manualAdjustment: Bool? = nil) {
            self.statutoryDeductionTypeId = statutoryDeductionTypeId
            self.amount = amount
            self.fixedAmount = fixedAmount
            self.manualAdjustment = manualAdjustment
        }
    }
}
