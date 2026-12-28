public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxLine: Hashable, Sendable, JSON.Coded {
        @Named("taxLineID")
        public var taxLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var description: String?
        @Named("isEmployerTax")
        public var isEmployerTax: Bool?
        public var amount: Double?
        @Named("globalTaxTypeID")
        public var globalTaxTypeId: String?
        @Named("manualAdjustment")
        public var manualAdjustment: Bool?

        public init(
            taxLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            description: String? = nil,
            isEmployerTax: Bool? = nil,
            amount: Double? = nil,
            globalTaxTypeId: String? = nil,
            manualAdjustment: Bool? = nil
        ) {
            self.taxLineId = taxLineId
            self.description = description
            self.isEmployerTax = isEmployerTax
            self.amount = amount
            self.globalTaxTypeId = globalTaxTypeId
            self.manualAdjustment = manualAdjustment
        }
    }
}
