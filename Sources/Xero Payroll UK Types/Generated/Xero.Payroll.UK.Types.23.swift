public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsTemplate: Hashable, Sendable, JSON.Coded {
        @Named("payTemplateEarningID")
        public var payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?
        @Named("fixedAmount")
        public var fixedAmount: Double?
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?

        public init(
            payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            numberOfUnits: Double? = nil,
            fixedAmount: Double? = nil,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil
        ) {
            self.payTemplateEarningId = payTemplateEarningId
            self.ratePerUnit = ratePerUnit
            self.numberOfUnits = numberOfUnits
            self.fixedAmount = fixedAmount
            self.earningsRateId = earningsRateId
            self.name = name
        }
    }
}
