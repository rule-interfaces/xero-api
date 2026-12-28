import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeOpeningBalances: Hashable, Sendable, JSON.Coded {
        @Named("statutoryAdoptionPay")
        public var statutoryAdoptionPay: Double?
        @Named("statutoryMaternityPay")
        public var statutoryMaternityPay: Double?
        @Named("statutoryPaternityPay")
        public var statutoryPaternityPay: Double?
        @Named("statutorySharedParentalPay")
        public var statutorySharedParentalPay: Double?
        @Named("statutorySickPay")
        public var statutorySickPay: Double?
        @Named("priorEmployeeNumber")
        public var priorEmployeeNumber: Double?

        public init(
            statutoryAdoptionPay: Double? = nil,
            statutoryMaternityPay: Double? = nil,
            statutoryPaternityPay: Double? = nil,
            statutorySharedParentalPay: Double? = nil,
            statutorySickPay: Double? = nil,
            priorEmployeeNumber: Double? = nil
        ) {
            self.statutoryAdoptionPay = statutoryAdoptionPay
            self.statutoryMaternityPay = statutoryMaternityPay
            self.statutoryPaternityPay = statutoryPaternityPay
            self.statutorySharedParentalPay = statutorySharedParentalPay
            self.statutorySickPay = statutorySickPay
            self.priorEmployeeNumber = priorEmployeeNumber
        }
    }
}
