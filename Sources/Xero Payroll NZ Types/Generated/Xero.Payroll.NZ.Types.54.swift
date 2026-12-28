public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReimbursementLine: Hashable, Sendable, JSON.Coded {
        @Named("reimbursementTypeID")
        public var reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var description: String?
        public var amount: Double?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?

        public init(reimbursementTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, description: String? = nil, amount: Double? = nil, ratePerUnit: Double? = nil, numberOfUnits: Double? = nil) {
            self.reimbursementTypeId = reimbursementTypeId
            self.description = description
            self.amount = amount
            self.ratePerUnit = ratePerUnit
            self.numberOfUnits = numberOfUnits
        }
    }
}
