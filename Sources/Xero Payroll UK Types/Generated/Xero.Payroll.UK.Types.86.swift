public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BenefitLine: Hashable, Sendable, JSON.Coded {
        @Named("benefitTypeID")
        public var benefitTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("displayName")
        public var displayName: String?
        public var amount: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        public var percentage: Double?

        public init(benefitTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, displayName: String? = nil, amount: Double? = nil, fixedAmount: Double? = nil, percentage: Double? = nil) {
            self.benefitTypeId = benefitTypeId
            self.displayName = displayName
            self.amount = amount
            self.fixedAmount = fixedAmount
            self.percentage = percentage
        }
    }
}
