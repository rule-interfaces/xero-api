public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLine: Hashable, Sendable, JSON.Coded {
        @Named("paymentLineID")
        public var paymentLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var amount: Double?
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("sortCode")
        public var sortCode: String?
        @Named("accountName")
        public var accountName: String?

        public init(paymentLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, amount: Double? = nil, accountNumber: String? = nil, sortCode: String? = nil, accountName: String? = nil) {
            self.paymentLineId = paymentLineId
            self.amount = amount
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.accountName = accountName
        }
    }
}
