public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentService: Hashable, Sendable, JSON.Coded {
        @Named("PaymentServiceID")
        public var paymentServiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("PaymentServiceName")
        public var paymentServiceName: String?
        @Named("PaymentServiceUrl")
        public var paymentServiceUrl: String?
        @Named("PayNowText")
        public var payNowText: String?
        @Named("PaymentServiceType")
        public var paymentServiceType: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Accounting.ValidationError]?

        public init(
            paymentServiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            paymentServiceName: String? = nil,
            paymentServiceUrl: String? = nil,
            payNowText: String? = nil,
            paymentServiceType: String? = nil,
            validationErrors: [Xero.Accounting.ValidationError]? = nil
        ) {
            self.paymentServiceId = paymentServiceId
            self.paymentServiceName = paymentServiceName
            self.paymentServiceUrl = paymentServiceUrl
            self.payNowText = payNowText
            self.paymentServiceType = paymentServiceType
            self.validationErrors = validationErrors
        }
    }
}
