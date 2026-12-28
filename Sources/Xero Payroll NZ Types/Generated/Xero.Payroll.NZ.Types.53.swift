public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeductionLine: Hashable, Sendable, JSON.Coded {
        @Named("deductionTypeID")
        public var deductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("displayName")
        public var displayName: String?
        public var amount: Double?
        @Named("subjectToTax")
        public var subjectToTax: Bool?
        public var percentage: Double?

        public init(deductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, displayName: String? = nil, amount: Double? = nil, subjectToTax: Bool? = nil, percentage: Double? = nil) {
            self.deductionTypeId = deductionTypeId
            self.displayName = displayName
            self.amount = amount
            self.subjectToTax = subjectToTax
            self.percentage = percentage
        }
    }
}
